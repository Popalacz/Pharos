import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Switches [AppColors] to the palette of the active theme and rebuilds the whole
/// tree when it changes, so widgets that read [AppColors] directly follow the theme
/// (including `const` widgets and screens that are already on the navigator stack).
class ThemeRebuilder extends StatefulWidget {
  const ThemeRebuilder({super.key, required this.child});

  final Widget child;

  @override
  State<ThemeRebuilder> createState() => _ThemeRebuilderState();
}

class _ThemeRebuilderState extends State<ThemeRebuilder> {
  @override
  Widget build(BuildContext context) {
    final bool paletteChanged = AppColors.apply(Theme.of(context).brightness);

    if (paletteChanged) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }

        _rebuildSubtree(context as Element);
      });
    }

    return widget.child;
  }

  void _rebuildSubtree(Element element) {
    element.visitChildren((Element child) {
      child.markNeedsBuild();
      _rebuildSubtree(child);
    });
  }
}
