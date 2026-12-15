import 'package:pharos/data/models/product_model.dart';

/// A product the customer bought earlier that wears out and has to be replaced after a set time.
class ReminderModel {
  const ReminderModel({
    required this.product,
    required this.lastPurchase,
    required this.intervalDays,
    required this.dueDate,
    required this.daysLeft,
  });

  /// Reminders due within this many days are marked as "soon".
  static const int dueSoonDays = 14;

  final ProductModel product;
  final DateTime lastPurchase;
  final int intervalDays;
  final DateTime dueDate;
  final int daysLeft;

  bool get isOverdue => daysLeft < 0;

  bool get isDueSoon => daysLeft <= dueSoonDays;

  factory ReminderModel.fromJson(Map<String, dynamic> json) {
    return ReminderModel(
      product: ProductModel.fromJson(Map<String, dynamic>.from(json['product'] as Map)),
      lastPurchase: DateTime.parse('${json['last_purchase']}'),
      intervalDays: int.tryParse('${json['interval_days']}') ?? 0,
      dueDate: DateTime.parse('${json['due_date']}'),
      daysLeft: int.tryParse('${json['days_left']}') ?? 0,
    );
  }
}
