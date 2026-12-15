import 'package:fpdart/fpdart.dart';
import 'package:pharos/core/error/failures.dart';
import 'package:pharos/core/network/api_service.dart';
import 'package:pharos/data/models/reminder_model.dart';

abstract class IReminderRepository {
  Future<Either<Failure, List<ReminderModel>>> getReminders();
}

class ReminderRepository implements IReminderRepository {
  ReminderRepository({ApiService? apiService, this.useMockData = false}) : _apiService = apiService ?? ApiService();

  final ApiService _apiService;
  final bool useMockData;

  @override
  Future<Either<Failure, List<ReminderModel>>> getReminders() async {
    if (useMockData) return const Right([]);

    return _apiService.getSafe(
      '/index.php',
      queryParameters: {
        'fc': 'module',
        'module': 'pharosapi',
        'controller': 'reminders',
        'action': 'get',
      },
      mapper: (json) {
        final dynamic rawReminders = json['reminders'];
        if (rawReminders is! List) return <ReminderModel>[];

        return rawReminders
            .whereType<Map>()
            .map((reminder) => ReminderModel.fromJson(Map<String, dynamic>.from(reminder)))
            .toList();
      },
    );
  }
}
