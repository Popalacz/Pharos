import 'package:pharos/core/utils/app_logger.dart';
import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:pharos/core/network/http_client.dart';
import 'package:flutter/foundation.dart';
import 'package:fpdart/fpdart.dart';
import '../api/api_config.dart';
import '../error/failures.dart';
import 'pharos_api_interceptor.dart';
import '../demo/demo_api_interceptor.dart';

class ApiService {
  late final Dio dio;
  PharosApiInterceptor? _apiInterceptor;

  static String? _sessionCookie;
  static String? get sessionCookie => _sessionCookie;

  static void setSessionCookie(String? cookie) {
    _sessionCookie = cookie;
  }

  static String? _authToken;
  static String? get authToken => _authToken;

  static void setAuthToken(String? token) {
    _authToken = (token == null || token.isEmpty) ? null : token;
  }

  /// Secret that proves ownership of a guest cart (issued by the shop together with the cart id).
  static String? _cartKey;
  static String? get cartKey => _cartKey;

  static void setCartKey(String? key) {
    _cartKey = (key == null || key.isEmpty) ? null : key;
  }

  static void clearSession() {
    _sessionCookie = null;
    _authToken = null;
  }

  static int defaultLanguageId = 1;

  static dynamic decodeJson(String source) => jsonDecode(source);

  ApiService() {
    dio = createHttpClient(
      baseUrl: ApiConfig.originUrl,
      headers: {
        'Accept': 'application/json',
        'X-Pharos-Platform': 'mobile-flutter',
      },
    );

    if (kDebugMode) {
      AppLog.d('Pharos API origin: ${ApiConfig.originUrl}');
      AppLog.d('Pharos API webservice: ${ApiConfig.baseUrl}');
    }

    _apiInterceptor = PharosApiInterceptor();
    dio.interceptors.add(_apiInterceptor!);

    if (ApiConfig.isDemoMode) {
      dio.interceptors.add(DemoApiInterceptor());
    }
  }

  void updateCartId(int? cartId) {
    if (_apiInterceptor != null) {
      _apiInterceptor!.cartId = cartId;
    }
  }

  Future<Either<Failure, T>> getSafe<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    required T Function(dynamic json) mapper,
  }) async {
    try {
      final response = await dio.get(path, queryParameters: queryParameters, options: options);
      return Right(mapper(response.data));
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ParsingFailure('Mapping error: $e'));
    }
  }

  Future<Either<Failure, T>> postSafe<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    dynamic data,
    Options? options,
    required T Function(dynamic json) mapper,
  }) async {
    try {
      final response = await dio.post(
        path,
        queryParameters: queryParameters,
        data: data,
        options: options,
      );
      return Right(mapper(response.data));
    } on DioException catch (e) {
      return Left(_handleDioError(e));
    } catch (e) {
      return Left(ParsingFailure('Mapping error: $e'));
    }
  }

  Failure _handleDioError(DioException e) {
    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.connectionError) {
      return const NetworkFailure();
    }

    final statusCode = e.response?.statusCode;
    final message = e.response?.data is Map
        ? (e.response?.data['message'] ?? e.response?.data['error'] ?? 'Server error').toString()
        : (e.message ?? 'Server error');

    if (statusCode == 401 || statusCode == 403) {
      return AuthFailure(message);
    }

    return ServerFailure(message, code: statusCode);
  }
}
