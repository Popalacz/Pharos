import 'package:pharos/core/utils/app_logger.dart';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:pharos/data/models/remote_settings_model.dart';
import '../network/api_service.dart';

class SettingsProvider extends ChangeNotifier {
  final ApiService apiService;
  RemoteSettings _settings = RemoteSettings.defaultSettings();

  RemoteSettings get settings => _settings;

  SettingsProvider({required this.apiService}) {
    _loadSettings();
  }

  Future<void> reload() async {
    await _loadSettings();
  }

  Future<void> _loadSettings() async {
    try {
      final response = await apiService.dio.get('/index.php', queryParameters: {
        'fc': 'module',
        'module': 'pharosapi',
        'controller': 'config',
      });

      if (response.statusCode == 200) {
        dynamic data = response.data;
        if (data is String) data = jsonDecode(data);
        if (data is Map<String, dynamic>) {
          _settings = RemoteSettings.fromJson(data);
        }
      }
    } catch (error) {
      AppLog.e('Settings Load Failure: $error');
    }

    notifyListeners();
  }


}


