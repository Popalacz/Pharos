import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:pharos/core/theme/app_spacing.dart';
import 'package:provider/provider.dart';
import 'package:pharos/core/providers/localization_provider.dart';
import 'package:pharos/core/providers/settings_provider.dart';
import 'package:pharos/core/theme/app_colors.dart';
import 'package:pharos/l10n/app_localizations.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:pharos/ui/widgets/animated_illustration.dart';
import 'package:pharos/ui/widgets/pharos_button.dart';
import 'package:webview_flutter/webview_flutter.dart';

class EventsScreen extends StatefulWidget {
  const EventsScreen({super.key});

  @override
  State<EventsScreen> createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  WebViewController? _webViewController;
  bool _isLoading = true;
  bool _hasError = false;
  bool _isInitialized = false;
  String? _calendarUrl;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_isInitialized) {
      _isInitialized = true;
      final settings = context.read<SettingsProvider>().settings;
      _calendarUrl = settings.hasPublicCalendar ? settings.publicCalendarEmbedUrl : null;
      if (!kIsWeb) {
        _initializeWebView();
      }
    }
  }

  Future<void> _openCalendarInBrowser() async {
    final calendarUrl = _calendarUrl;
    if (calendarUrl == null) return;

    await launchUrl(Uri.parse(calendarUrl), mode: LaunchMode.externalApplication);
  }

  Widget _buildWebFallback(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.s32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedIllustration(icon: Icons.event_available_outlined, color: AppColors.accentText, size: 140),
            const SizedBox(height: AppSpacing.s24),
            Text(l10n.calendar, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: AppSpacing.s12),
            Text(l10n.calendarWebMessage, textAlign: TextAlign.center, style: TextStyle(color: AppColors.textMuted)),
            const SizedBox(height: AppSpacing.s32),
            PharosButton(label: l10n.calendarOpenExternal, onPressed: _openCalendarInBrowser),
          ],
        ),
      ),
    );
  }

  void _initializeWebView() {
    final calendarUrl = _calendarUrl;
    if (calendarUrl == null) return;

    _webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (_) => setState(() => _isLoading = true),
          onPageFinished: (_) => setState(() => _isLoading = false),
          onWebResourceError: (_) => setState(() {
            _isLoading = false;
            _hasError = true;
          }),
        ),
      )
      ..loadRequest(Uri.parse(calendarUrl));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final settings = context.watch<SettingsProvider>().settings;
    final title = _calendarUrl == null
        ? l10n.calendar
        : settings.publicCalendarTitleFor(Localizations.localeOf(context).languageCode);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(
          title.toUpperCase(),
          style: const TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2, fontSize: 16),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: _calendarUrl == null
          ? Center(child: Text(l10n.calendarUnavailable, style: TextStyle(color: AppColors.textMuted)))
          : kIsWeb
          ? _buildWebFallback(context)
          : _hasError
          ? _buildErrorState(context)
          : Stack(
              children: [
                if (_webViewController != null)
                  WebViewWidget(controller: _webViewController!),
                if (_isLoading) _buildLoadingState(),
              ],
            ),
    );
  }

  Widget _buildLoadingState() {
    return Shimmer.fromColors(
      baseColor: AppColors.surface,
      highlightColor: Color.alphaBlend(AppColors.divider, AppColors.surface),
      child: Container(
        margin: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.text,
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(l10n.calendarLoadError, textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.s16),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  _hasError = false;
                  _isLoading = true;
                });
                _initializeWebView();
              },
              child: Text(l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}
