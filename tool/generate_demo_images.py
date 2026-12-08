#!/usr/bin/env python3
"""Generates text-free placeholder images for the offline demo (assets/demo/).

Usage: python3 -I tool/generate_demo_images.py
Requires Pillow. The output is committed, so this only needs to run when the
demo catalog in lib/core/demo/demo_catalog.dart changes.
"""
import os

from PIL import Image, ImageDraw

OUTPUT_DIRECTORY = os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'assets', 'demo')

CATEGORY_COLORS = {
    'lighting': ((255, 183, 77), (230, 81, 0)),
    'smarthome': ((77, 208, 225), (0, 96, 100)),
    'audio': ((159, 168, 218), (26, 35, 126)),
    'accessories': ((176, 190, 197), (38, 50, 56)),
}

# (file key, category key, label, shape)
PRODUCTS = [
    ('p1', 'lighting', 'Lampa biurkowa LED', 'lamp'),
    ('p2', 'lighting', 'Lampa podłogowa Arc', 'lamp'),
    ('p3', 'lighting', 'Kinkiet LED Nordic', 'lamp'),
    ('p4', 'smarthome', 'Żarówka Wi-Fi RGB', 'bulb'),
    ('p5', 'smarthome', 'Czujnik ruchu', 'sensor'),
    ('p6', 'smarthome', 'Smart Hub', 'sensor'),
    ('p7', 'audio', 'Słuchawki Hi-Fi Gold', 'headphones'),
    ('p8', 'audio', 'Głośnik Beam', 'speaker'),
    ('p9', 'audio', 'Soundbar Studio', 'speaker'),
    ('p10', 'audio', 'Słuchawki Air', 'headphones'),
    ('p11', 'accessories', 'Kabel USB-C', 'cable'),
    ('p12', 'accessories', 'Ładowarka bezprzewodowa', 'sensor'),
]

BANNERS = [
    ('banner1', 'audio', 'Nowa kolekcja Audio'),
    ('banner2', 'smarthome', 'Smart Home -20%'),
    ('banner3', 'lighting', 'Światło, które pracuje'),
]

CATEGORIES = [
    ('cat1', 'lighting', 'Oświetlenie'),
    ('cat2', 'smarthome', 'Smart Home'),
    ('cat3', 'audio', 'Audio'),
    ('cat4', 'accessories', 'Akcesoria'),
]


def make_gradient(size, top_color, bottom_color):
    width, height = size
    image = Image.new('RGB', size)
    draw = ImageDraw.Draw(image)
    for row in range(height):
        ratio = row / max(height - 1, 1)
        color = tuple(int(top_color[i] + (bottom_color[i] - top_color[i]) * ratio) for i in range(3))
        draw.line([(0, row), (width, row)], fill=color)
    return image


def draw_shape(draw, shape, center, scale, variant):
    center_x, center_y = center
    fill = (255, 255, 255, 235) if variant == 0 else (255, 255, 255, 190)
    if shape == 'lamp':
        draw.polygon([(center_x - scale * 0.5, center_y - scale * 0.2), (center_x + scale * 0.5, center_y - scale * 0.2),
                      (center_x + scale * 0.25, center_y - scale * 0.7), (center_x - scale * 0.25, center_y - scale * 0.7)], fill=fill)
        draw.rectangle([center_x - scale * 0.04, center_y - scale * 0.2, center_x + scale * 0.04, center_y + scale * 0.6], fill=fill)
        draw.ellipse([center_x - scale * 0.35, center_y + scale * 0.55, center_x + scale * 0.35, center_y + scale * 0.7], fill=fill)
    elif shape == 'bulb':
        draw.ellipse([center_x - scale * 0.4, center_y - scale * 0.6, center_x + scale * 0.4, center_y + scale * 0.2], fill=fill)
        draw.rectangle([center_x - scale * 0.2, center_y + scale * 0.15, center_x + scale * 0.2, center_y + scale * 0.5], fill=fill)
    elif shape == 'headphones':
        draw.arc([center_x - scale * 0.5, center_y - scale * 0.6, center_x + scale * 0.5, center_y + scale * 0.4],
                 180, 360, fill=fill, width=int(scale * 0.1))
        draw.rounded_rectangle([center_x - scale * 0.6, center_y - scale * 0.15, center_x - scale * 0.3, center_y + scale * 0.4],
                               radius=int(scale * 0.1), fill=fill)
        draw.rounded_rectangle([center_x + scale * 0.3, center_y - scale * 0.15, center_x + scale * 0.6, center_y + scale * 0.4],
                               radius=int(scale * 0.1), fill=fill)
    elif shape == 'speaker':
        draw.rounded_rectangle([center_x - scale * 0.45, center_y - scale * 0.6, center_x + scale * 0.45, center_y + scale * 0.6],
                               radius=int(scale * 0.12), fill=fill)
        draw.ellipse([center_x - scale * 0.25, center_y - scale * 0.1, center_x + scale * 0.25, center_y + scale * 0.4], fill=(0, 0, 0, 90))
        draw.ellipse([center_x - scale * 0.12, center_y - scale * 0.45, center_x + scale * 0.12, center_y - scale * 0.21], fill=(0, 0, 0, 90))
    elif shape == 'cable':
        draw.arc([center_x - scale * 0.6, center_y - scale * 0.4, center_x + scale * 0.2, center_y + scale * 0.5],
                 90, 360, fill=fill, width=int(scale * 0.07))
        draw.rounded_rectangle([center_x + scale * 0.1, center_y - scale * 0.5, center_x + scale * 0.3, center_y - scale * 0.1],
                               radius=int(scale * 0.04), fill=fill)
    else:
        draw.rounded_rectangle([center_x - scale * 0.45, center_y - scale * 0.35, center_x + scale * 0.45, center_y + scale * 0.35],
                               radius=int(scale * 0.15), fill=fill)
        draw.ellipse([center_x - scale * 0.12, center_y - scale * 0.12, center_x + scale * 0.12, center_y + scale * 0.12], fill=(0, 0, 0, 90))


def render_product(file_key, category_key, label, shape, variant):
    top_color, bottom_color = CATEGORY_COLORS[category_key]
    if variant == 1:
        top_color, bottom_color = bottom_color, top_color
    image = make_gradient((600, 600), top_color, bottom_color).convert('RGBA')
    overlay = Image.new('RGBA', image.size, (0, 0, 0, 0))
    draw_shape(ImageDraw.Draw(overlay), shape, (300, 270), 300 if variant == 0 else 260, variant)
    image = Image.alpha_composite(image, overlay)
    image.convert('RGB').save(os.path.join(OUTPUT_DIRECTORY, f'{file_key}_{variant + 1}.jpg'), quality=82)


def render_banner(file_key, category_key, label):
    top_color, bottom_color = CATEGORY_COLORS[category_key]
    image = make_gradient((1000, 400), top_color, bottom_color).convert('RGBA')
    image.convert('RGB').save(os.path.join(OUTPUT_DIRECTORY, f'{file_key}.jpg'), quality=82)


def render_category(file_key, category_key, label):
    top_color, bottom_color = CATEGORY_COLORS[category_key]
    image = make_gradient((400, 400), top_color, bottom_color).convert('RGBA')
    image.convert('RGB').save(os.path.join(OUTPUT_DIRECTORY, f'{file_key}.jpg'), quality=82)


def main():
    os.makedirs(OUTPUT_DIRECTORY, exist_ok=True)
    for file_key, category_key, label, shape in PRODUCTS:
        for variant in (0, 1):
            render_product(file_key, category_key, label, shape, variant)
    for file_key, category_key, label in BANNERS:
        render_banner(file_key, category_key, label)
    for file_key, category_key, label in CATEGORIES:
        render_category(file_key, category_key, label)


if __name__ == '__main__':
    main()
