import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pharos/core/theme/app_colors.dart';

double _contrast(Color foreground, Color background) {
  final double first = foreground.computeLuminance();
  final double second = background.computeLuminance();

  return (max(first, second) + 0.05) / (min(first, second) + 0.05);
}

List<String> _unreadablePairs(AppPalette palette) {
  final surfaces = {'background': palette.background, 'surface': palette.surface, 'fill': palette.fill};
  final texts = {
    'text': palette.text,
    'textSecondary': palette.textSecondary,
    'textMuted': palette.textMuted,
    'accentText': palette.accentText,
    'success': palette.success,
    'error': palette.error,
  };
  final failures = <String>[];

  for (final text in texts.entries) {
    for (final surface in surfaces.entries) {
      final double ratio = _contrast(text.value, surface.value);

      if (ratio < 4.5) {
        failures.add('${text.key} on ${surface.key}: ${ratio.toStringAsFixed(2)}');
      }
    }
  }

  return failures;
}

void main() {
  // WCAG 1.4.3: normal text needs at least 4.5:1 against the surfaces it is drawn on.
  test('text colours of the light palette are readable', () {
    expect(_unreadablePairs(AppPalette.light), isEmpty);
  });

  test('text colours of the dark palette are readable', () {
    expect(_unreadablePairs(AppPalette.dark), isEmpty);
  });
}
