#!/usr/bin/env python3
"""Local demo proxy: serves the Pharos web build and forwards everything else to the live shop.

The hosting serves a certificate that does not cover the shop domain, so browsers reject it.
This proxy talks to the shop with certificate verification switched off (demo only), rewrites
absolute shop URLs in responses to the local address and adds the WebService key to /api calls.

Usage: live-proxy.py <web_root> [--port 8080]
Environment:
  PHAROS_SHOP_HOST       shop host name (default: pharos-api.tech)
  PHAROS_API_KEY_FILE    file with the WebService key (default: ~/.config/pharos/api-key)
"""
import argparse
import binascii
import http.client
import http.server
import os
import hashlib
import re
import ssl
import sys
import threading
import time

SHOP_HOST = os.environ.get("PHAROS_SHOP_HOST", "pharos-api.tech")
KEY_FILE = os.path.expanduser(os.environ.get("PHAROS_API_KEY_FILE", "~/.config/pharos/api-key"))
TEXT_TYPES = ("text/", "application/json", "application/javascript", "application/xml")
DROPPED_RESPONSE_HEADERS = {
    "transfer-encoding", "content-length", "connection", "content-encoding",
    "strict-transport-security", "keep-alive", "www-authenticate",
}
MAX_PARALLEL_REQUESTS = 3
MAX_RETRIES = 6
MAX_RETRY_WAIT_SECONDS = 10
IMAGE_PATH = re.compile(r"\.(jpe?g|png|gif|webp|svg|ico)(\?.*)?$", re.IGNORECASE)
CACHE_DIRECTORY = os.path.expanduser(os.environ.get("PHAROS_CACHE_DIRECTORY", "~/.cache/pharos-live/images"))
SHOP_SLOTS = threading.BoundedSemaphore(MAX_PARALLEL_REQUESTS)
DROPPED_COOKIE_FLAGS = ("secure", "httponly")
DROPPED_COOKIE_PREFIXES = ("domain=", "samesite=")


def read_api_key():
    try:
        with open(KEY_FILE, encoding="utf-8") as key_file:
            return key_file.read().strip()
    except OSError:
        return ""


def basic_authorization(api_key):
    token = binascii.b2a_base64((api_key + ":").encode(), newline=False).decode()
    return "Basic " + token


class ProxyHandler(http.server.SimpleHTTPRequestHandler):
    web_root = "."
    local_origin = "http://127.0.0.1:8080"

    def __init__(self, *args, **kwargs):
        super().__init__(*args, directory=self.web_root, **kwargs)

    def log_message(self, format, *args):
        sys.stderr.write("%s %s\n" % (self.command, self.path))

    def is_static(self):
        if self.command not in ("GET", "HEAD"):
            return False

        path = self.path.split("?", 1)[0]
        if path == "/":
            return True

        return os.path.isfile(self.translate_path(path))

    def handle_any(self):
        if not self.is_static():
            self.forward()
            return

        if self.command == "HEAD":
            super().do_HEAD()
            return

        super().do_GET()

    do_GET = do_HEAD = do_POST = do_PUT = do_PATCH = do_DELETE = do_OPTIONS = handle_any

    def rewrite(self, payload):
        local_escaped = self.local_origin.replace("/", "\\/")
        payload = payload.replace(("https://" + SHOP_HOST).encode(), self.local_origin.encode())
        payload = payload.replace(("https:\\/\\/" + SHOP_HOST).encode(), local_escaped.encode())

        return payload

    def sanitize_cookie(self, value):
        parts = []
        for part in value.split(";"):
            lowered = part.strip().lower()
            if lowered in DROPPED_COOKIE_FLAGS or lowered.startswith(DROPPED_COOKIE_PREFIXES):
                continue
            parts.append(part)

        return ";".join(parts)

    def image_cache_file(self):
        if self.command != "GET" or not IMAGE_PATH.search(self.path):
            return None

        return os.path.join(CACHE_DIRECTORY, hashlib.sha256(self.path.encode()).hexdigest())

    def fetch_from_shop(self, body, headers):
        """Send one request to the shop, a few at a time, retrying when the host answers 429."""
        context = ssl.create_default_context()
        context.check_hostname = False
        context.verify_mode = ssl.CERT_NONE

        for attempt in range(MAX_RETRIES + 1):
            with SHOP_SLOTS:
                connection = http.client.HTTPSConnection(SHOP_HOST, context=context, timeout=30)
                connection.request(self.command, self.path, body=body, headers=headers)
                response = connection.getresponse()
                payload = response.read()
                connection.close()

            retry_after = response.getheader("Retry-After", "")
            is_module_limit = response.getheader("Content-Type", "").startswith("application/json")
            long_wait = retry_after.isdigit() and int(retry_after) > MAX_RETRY_WAIT_SECONDS
            if response.status != 429 or attempt == MAX_RETRIES or is_module_limit or long_wait:
                return response, payload

            time.sleep(min(float(retry_after), MAX_RETRY_WAIT_SECONDS) if retry_after.isdigit() else 1.0 + attempt)

        return response, payload

    def forward(self):
        length = int(self.headers.get("Content-Length") or 0)
        body = self.rfile.read(length) if length else None
        skipped = ("host", "accept-encoding", "origin", "referer", "connection")
        headers = {name: value for name, value in self.headers.items() if name.lower() not in skipped}
        headers["Host"] = SHOP_HOST
        headers["Accept-Encoding"] = "identity"

        api_key = read_api_key()
        if api_key and self.path.startswith("/api"):
            headers["Authorization"] = basic_authorization(api_key)

        cache_file = self.image_cache_file()
        if cache_file and os.path.isfile(cache_file + ".type"):
            with open(cache_file + ".type", encoding="utf-8") as type_file:
                content_type = type_file.read()
            with open(cache_file, "rb") as image_file:
                payload = image_file.read()
            self.send_response(200)
            self.send_header("Content-Type", content_type)
            self.send_header("Content-Length", str(len(payload)))
            self.send_header("Cache-Control", "max-age=86400")
            self.end_headers()
            self.wfile.write(payload)

            return

        try:
            response, payload = self.fetch_from_shop(body, headers)
        except (OSError, http.client.HTTPException) as error:
            message = ("Proxy: brak polaczenia ze sklepem (%s)" % error).encode()
            self.send_response(502)
            self.send_header("Content-Type", "text/plain; charset=utf-8")
            self.send_header("Content-Length", str(len(message)))
            self.end_headers()
            self.wfile.write(message)

            return

        content_type = response.getheader("Content-Type", "")
        if cache_file and response.status == 200 and content_type.startswith("image/"):
            os.makedirs(CACHE_DIRECTORY, exist_ok=True)
            with open(cache_file, "wb") as image_file:
                image_file.write(payload)
            with open(cache_file + ".type", "w", encoding="utf-8") as type_file:
                type_file.write(content_type)

        if content_type.startswith(TEXT_TYPES):
            payload = self.rewrite(payload)

        sys.stderr.write("  -> %d %s\n" % (response.status, self.path.split("?")[0]))
        self.send_response(response.status)
        for name, value in response.getheaders():
            lowered = name.lower()
            if lowered in DROPPED_RESPONSE_HEADERS:
                continue

            if lowered == "location":
                value = value.replace("https://" + SHOP_HOST, self.local_origin)

            if lowered == "set-cookie":
                value = self.sanitize_cookie(value)

            self.send_header(name, value)

        self.send_header("Content-Length", str(len(payload)))
        self.end_headers()
        if self.command != "HEAD":
            self.wfile.write(payload)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("web_root")
    parser.add_argument("--port", type=int, default=8080)
    arguments = parser.parse_args()

    ProxyHandler.web_root = os.path.abspath(arguments.web_root)
    ProxyHandler.local_origin = "http://127.0.0.1:%d" % arguments.port
    server = http.server.ThreadingHTTPServer(("127.0.0.1", arguments.port), ProxyHandler)
    print("Pharos live proxy: %s -> https://%s" % (ProxyHandler.local_origin, SHOP_HOST))
    server.serve_forever()


if __name__ == "__main__":
    main()
