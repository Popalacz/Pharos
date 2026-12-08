import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Semantic colour of an order status: green for finished, orange for in progress,
/// red for cancelled or failed. The brand accent is never used for statuses.
abstract final class OrderStatusColor {
  static const List<String> _finishedMarkers = <String>['dostarczon', 'zrealizowan', 'delivered', 'completed', 'fulfilled'];
  static const List<String> _failedMarkers = <String>['anulowan', 'odrzucon', 'błąd', 'blad', 'zwrot', 'cancel', 'refund', 'fail', 'error', 'reject'];

  static Color of(String status) {
    final String normalized = status.toLowerCase();

    if (_failedMarkers.any(normalized.contains)) {
      return AppColors.error;
    }

    if (_finishedMarkers.any(normalized.contains)) {
      return AppColors.success;
    }

    return AppColors.inProgress;
  }
}
