import 'package:flutter/widgets.dart';

/// Above this text scale the checkout switches to a layout that keeps the form visible (WCAG 1.4.4).
const double _largeTextScale = 1.3;

bool usesLargeText(BuildContext context) => MediaQuery.textScalerOf(context).scale(1) > _largeTextScale;
