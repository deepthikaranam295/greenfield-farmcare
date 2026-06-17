import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import '../core/constants/api_constants.dart';
import '../core/utils/secure_storage.dart';
import 'api_service.dart';

// Dio instance used for multipart requests (FarmUpdate create with photos)
class DioService {
  static Dio? _dio;

  static Dio get _instance {
    _dio ??= Dio(BaseOptions(
      baseUrl: ApiConstants.baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 60),
    ));
    return _dio!;
  }

  static Future<ApiResponse<T>> postMultipart<T>(
    String path,
    FormData formData,
    T Function(dynamic) fromJson,
  ) async {
    try {
      final token = await SecureStorage.getAccessToken();
      final res = await _instance.post(
        path,
        data: formData,
        options: Options(
          headers: {
            if (token != null) 'Authorization': 'Bearer $token',
          },
        ),
      );
      final body = res.data;
      final success = body['success'] ?? false;
      final message = body['message'] ?? '';
      final data = body['data'];
      if (success && data != null) {
        return ApiResponse(success: true, message: message, data: fromJson(data));
      }
      return ApiResponse(success: success, message: message);
    } on DioException catch (e) {
      final msg = e.response?.data?['message'] ?? e.message ?? 'Request failed';
      return ApiResponse(success: false, message: msg);
    } catch (e) {
      return ApiResponse(success: false, message: e.toString());
    }
  }
}
