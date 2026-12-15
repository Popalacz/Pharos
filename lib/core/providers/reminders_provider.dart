import 'package:flutter/material.dart';
import 'package:pharos/core/providers/user_provider.dart';
import 'package:pharos/core/utils/app_logger.dart';
import 'package:pharos/data/models/reminder_model.dart';
import 'package:pharos/data/repositories/reminder_repository.dart';

/// Replacement reminders of the logged-in customer (for example a water filter bought 6 months ago).
class RemindersProvider extends ChangeNotifier {
  RemindersProvider({required IReminderRepository repository}) : _repository = repository;

  final IReminderRepository _repository;

  List<ReminderModel> _reminders = const [];
  bool _isLoading = false;
  bool _hasError = false;
  int? _loadedForCustomerId;

  List<ReminderModel> get reminders => _reminders;

  bool get isLoading => _isLoading;

  bool get hasError => _hasError;

  int get dueSoonCount => _reminders.where((reminder) => reminder.isDueSoon).length;

  /// Called whenever the user provider changes; reloads only when the customer is a different one.
  void updateUser(UserProvider userProvider) {
    final customerId = userProvider.user?.id;
    if (customerId == _loadedForCustomerId) return;

    _loadedForCustomerId = customerId;
    // Deferred, because this runs while the widget tree is being built.
    Future.microtask(() => loadFor(customerId));
  }

  Future<void> loadFor(int? customerId) async {
    if (customerId == null) {
      _reminders = const [];
      _hasError = false;
      _isLoading = false;
      notifyListeners();

      return;
    }

    _isLoading = true;
    _hasError = false;
    notifyListeners();

    final result = await _repository.getReminders();
    result.fold(
      (failure) {
        AppLog.e('Reminders load failure: $failure');
        _hasError = true;
      },
      (reminders) => _reminders = reminders,
    );

    _isLoading = false;
    notifyListeners();
  }

  Future<void> reload() => loadFor(_loadedForCustomerId);
}
