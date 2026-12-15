import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:pharos/core/error/failures.dart';
import 'package:pharos/core/providers/reminders_provider.dart';
import 'package:pharos/data/models/reminder_model.dart';
import 'package:pharos/data/repositories/reminder_repository.dart';

Map<String, dynamic> _reminderJson({required int daysLeft, int productId = 7}) => {
      'product': {'id': productId, 'name': 'Water filter'},
      'last_purchase': '2026-06-18',
      'interval_days': 180,
      'due_date': '2026-12-15',
      'days_left': daysLeft,
    };

class _FakeReminderRepository implements IReminderRepository {
  _FakeReminderRepository(this._result);

  Either<Failure, List<ReminderModel>> _result;
  int calls = 0;

  @override
  Future<Either<Failure, List<ReminderModel>>> getReminders() async {
    calls++;

    return _result;
  }
}

void main() {
  group('ReminderModel', () {
    test('reads the shop response', () {
      final reminder = ReminderModel.fromJson(_reminderJson(daysLeft: 12));

      expect(reminder.product.name, 'Water filter');
      expect(reminder.intervalDays, 180);
      expect(reminder.lastPurchase, DateTime(2026, 6, 18));
      expect(reminder.dueDate, DateTime(2026, 12, 15));
      expect(reminder.daysLeft, 12);
    });

    test('is overdue only after the due date', () {
      expect(ReminderModel.fromJson(_reminderJson(daysLeft: -1)).isOverdue, isTrue);
      expect(ReminderModel.fromJson(_reminderJson(daysLeft: 0)).isOverdue, isFalse);
    });

    test('is due soon within the configured number of days and when overdue', () {
      expect(ReminderModel.fromJson(_reminderJson(daysLeft: ReminderModel.dueSoonDays)).isDueSoon, isTrue);
      expect(ReminderModel.fromJson(_reminderJson(daysLeft: ReminderModel.dueSoonDays + 1)).isDueSoon, isFalse);
      expect(ReminderModel.fromJson(_reminderJson(daysLeft: -30)).isDueSoon, isTrue);
    });
  });

  group('RemindersProvider', () {
    test('loads the reminders of a customer and counts those due soon', () async {
      final repository = _FakeReminderRepository(Right([
        ReminderModel.fromJson(_reminderJson(daysLeft: 3, productId: 1)),
        ReminderModel.fromJson(_reminderJson(daysLeft: 90, productId: 2)),
      ]));
      final provider = RemindersProvider(repository: repository);

      await provider.loadFor(42);

      expect(provider.reminders, hasLength(2));
      expect(provider.dueSoonCount, 1);
      expect(provider.hasError, isFalse);
      expect(provider.isLoading, isFalse);
    });

    test('reports an error when the shop does not answer', () async {
      final provider = RemindersProvider(repository: _FakeReminderRepository(const Left(ServerFailure('down'))));

      await provider.loadFor(42);

      expect(provider.hasError, isTrue);
      expect(provider.reminders, isEmpty);
    });

    test('clears the reminders and does not call the shop when nobody is logged in', () async {
      final repository = _FakeReminderRepository(Right([ReminderModel.fromJson(_reminderJson(daysLeft: 3))]));
      final provider = RemindersProvider(repository: repository);

      await provider.loadFor(42);
      await provider.loadFor(null);

      expect(provider.reminders, isEmpty);
      expect(repository.calls, 1);
    });
  });
}
