import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:pharos/core/error/failures.dart';
import 'package:pharos/core/providers/reminders_provider.dart';
import 'package:pharos/core/services/reminder_notification_planner.dart';
import 'package:pharos/core/services/reminder_notifier.dart';
import 'package:pharos/data/models/reminder_model.dart';
import 'package:pharos/data/repositories/reminder_repository.dart';
import 'package:pharos/l10n/app_localizations.dart';

final DateTime _now = DateTime(2026, 12, 15, 12);

ReminderModel _reminderDueIn(int days, {int productId = 7, String name = 'Water filter'}) {
  final due = DateTime(2026, 12, 15).add(Duration(days: days));

  return ReminderModel(
    product: ReminderModel.fromJson({
      'product': {'id': productId, 'name': name},
      'last_purchase': '2026-06-01',
      'interval_days': 180,
      'due_date': '2026-12-15',
      'days_left': 0,
    }).product,
    lastPurchase: DateTime(2026, 6, 1),
    intervalDays: 180,
    dueDate: due,
    daysLeft: days,
  );
}

class _FakeRepository implements IReminderRepository {
  _FakeRepository(this.result);

  Either<Failure, List<ReminderModel>> result;

  @override
  Future<Either<Failure, List<ReminderModel>>> getReminders() async => result;
}

class _RecordingNotifier implements ReminderNotifier {
  final List<List<ReminderNotificationMessage>> calls = [];
  String? lastChannelName;

  @override
  Future<void> replaceAll(List<ReminderNotificationMessage> messages, {required String channelName}) async {
    calls.add(messages);
    lastChannelName = channelName;
  }
}

void main() {
  const planner = ReminderNotificationPlanner();

  group('ReminderNotificationPlanner', () {
    test('announces a week before the due date at 9:00 when that moment is still ahead', () {
      final planned = planner.plan([_reminderDueIn(20)], _now);

      expect(planned, hasLength(1));
      expect(planned.single.isDueDay, isFalse);
      expect(planned.single.showAt, DateTime(2026, 12, 28, 9));
    });

    test('announces on the due date when the week before has already passed', () {
      final planned = planner.plan([_reminderDueIn(3)], _now);

      expect(planned.single.isDueDay, isTrue);
      expect(planned.single.showAt, DateTime(2026, 12, 18, 9));
    });

    test('announces on the due date when it is exactly seven days away, because 9:00 today has already passed', () {
      final planned = planner.plan([_reminderDueIn(7)], _now);

      expect(planned.single.isDueDay, isTrue);
    });

    test('skips reminders due today after 9:00 and overdue ones', () {
      expect(planner.plan([_reminderDueIn(0)], _now), isEmpty);
      expect(planner.plan([_reminderDueIn(-4)], _now), isEmpty);
    });

    test('uses the product id as the notification id', () {
      expect(planner.plan([_reminderDueIn(20, productId: 99)], _now).single.id, 99);
    });
  });

  group('RemindersProvider notifications', () {
    final polish = lookupAppLocalizations(const Locale('pl'));
    final english = lookupAppLocalizations(const Locale('en'));

    RemindersProvider providerWith(_FakeRepository repository, _RecordingNotifier notifier) =>
        RemindersProvider(repository: repository, notifier: notifier, now: () => _now);

    test('schedules texts in the app language after a successful load', () async {
      final notifier = _RecordingNotifier();
      final provider = providerWith(_FakeRepository(Right([_reminderDueIn(3, name: 'Filtr')])), notifier)
        ..updateLocalizations(polish);

      await provider.loadFor(1);

      expect(notifier.calls, hasLength(1));
      expect(notifier.calls.single.single.title, polish.reminderNotificationTitle);
      expect(notifier.calls.single.single.body, polish.reminderNotificationToday('Filtr'));
      expect(notifier.lastChannelName, polish.remindersTitle);
    });

    test('plans again in the new language when the language changes', () async {
      final notifier = _RecordingNotifier();
      final provider = providerWith(_FakeRepository(Right([_reminderDueIn(20, name: 'Filter')])), notifier)
        ..updateLocalizations(polish);
      await provider.loadFor(1);

      provider.updateLocalizations(english);
      await Future<void>.delayed(Duration.zero);

      expect(notifier.calls, hasLength(2));
      expect(notifier.calls.last.single.body, english.reminderNotificationSoon('Filter'));
    });

    test('keeps the notifications set earlier when the shop cannot be reached', () async {
      final notifier = _RecordingNotifier();
      final provider = providerWith(_FakeRepository(const Left(ServerFailure('offline'))), notifier)
        ..updateLocalizations(polish);

      await provider.loadFor(1);

      expect(notifier.calls, isEmpty);
    });

    test('removes all notifications when the customer logs out', () async {
      final notifier = _RecordingNotifier();
      final provider = providerWith(_FakeRepository(Right([_reminderDueIn(3)])), notifier)..updateLocalizations(polish);
      await provider.loadFor(1);

      await provider.loadFor(null);

      expect(notifier.calls.last, isEmpty);
    });

    test('does not schedule anything before the app language is known', () async {
      final notifier = _RecordingNotifier();
      final provider = providerWith(_FakeRepository(Right([_reminderDueIn(3)])), notifier);

      await provider.loadFor(1);

      expect(notifier.calls, isEmpty);
    });
  });
}
