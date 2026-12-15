import 'package:flutter/material.dart';
import 'package:pharos/core/providers/user_provider.dart';
import 'package:pharos/core/services/reminder_notification_planner.dart';
import 'package:pharos/core/services/reminder_notifier.dart';
import 'package:pharos/core/utils/app_logger.dart';
import 'package:pharos/data/models/reminder_model.dart';
import 'package:pharos/data/repositories/reminder_repository.dart';
import 'package:pharos/l10n/app_localizations.dart';

/// Replacement reminders of the logged-in customer (for example a water filter bought 6 months ago).
class RemindersProvider extends ChangeNotifier {
  RemindersProvider({
    required IReminderRepository repository,
    ReminderNotifier? notifier,
    ReminderNotificationPlanner planner = const ReminderNotificationPlanner(),
    DateTime Function() now = DateTime.now,
  })  : _repository = repository,
        _notifier = notifier,
        _planner = planner,
        _now = now;

  final IReminderRepository _repository;
  final ReminderNotifier? _notifier;
  final ReminderNotificationPlanner _planner;
  final DateTime Function() _now;
  AppLocalizations? _l10n;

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

  /// The notification texts follow the app language, so they are planned again when the language changes.
  void updateLocalizations(AppLocalizations l10n) {
    final languageChanged = _l10n?.localeName != l10n.localeName;
    _l10n = l10n;
    if (languageChanged && _reminders.isNotEmpty) {
      _scheduleNotifications();
    }
  }

  Future<void> _scheduleNotifications() async {
    final notifier = _notifier;
    final l10n = _l10n;
    if (notifier == null || l10n == null) return;

    final messages = [
      for (final planned in _planner.plan(_reminders, _now()))
        ReminderNotificationMessage(
          id: planned.id,
          showAt: planned.showAt,
          title: l10n.reminderNotificationTitle,
          body: planned.isDueDay
              ? l10n.reminderNotificationToday(planned.reminder.product.name)
              : l10n.reminderNotificationSoon(planned.reminder.product.name),
        ),
    ];

    await notifier.replaceAll(messages, channelName: l10n.remindersTitle);
  }

  Future<void> loadFor(int? customerId) async {
    if (customerId == null) {
      _reminders = const [];
      _hasError = false;
      _isLoading = false;
      notifyListeners();
      await _scheduleNotifications();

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

    // After a failed load the old plan stays: an offline start must not delete notifications set earlier.
    if (!_hasError) await _scheduleNotifications();
  }

  Future<void> reload() => loadFor(_loadedForCustomerId);
}
