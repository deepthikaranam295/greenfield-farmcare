import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../core/utils/secure_storage.dart';

class ApiResponse<T> {
  final bool success;
  final String message;
  final T? data;

  const ApiResponse({
    required this.success,
    required this.message,
    this.data,
  });
}

class ApiService {
  static Future<Map<String, String>> _headers() async {
    final token = await SecureStorage.getAccessToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  static Future<ApiResponse<T>> get<T>(
    String url,
    T Function(dynamic) fromJson,
  ) async {
    try {
      final res = await http.get(
        Uri.parse(url),
        headers: await _headers(),
      );
      return _handle(res, fromJson);
    } catch (e) {
      return ApiResponse(success: false, message: e.toString());
    }
  }

  static Future<ApiResponse<T>> post<T>(
    String url,
    Map<String, dynamic> body,
    T Function(dynamic) fromJson,
  ) async {
    try {
      final res = await http.post(
        Uri.parse(url),
        headers: await _headers(),
        body: jsonEncode(body),
      );
      return _handle(res, fromJson);
    } catch (e) {
      return ApiResponse(success: false, message: e.toString());
    }
  }

  static Future<ApiResponse<T>> put<T>(
    String url,
    Map<String, dynamic> body,
    T Function(dynamic) fromJson,
  ) async {
    try {
      final res = await http.put(
        Uri.parse(url),
        headers: await _headers(),
        body: jsonEncode(body),
      );
      return _handle(res, fromJson);
    } catch (e) {
      return ApiResponse(success: false, message: e.toString());
    }
  }

  static Future<ApiResponse<T>> patch<T>(
    String url,
    Map<String, dynamic> body,
    T Function(dynamic) fromJson,
  ) async {
    try {
      final res = await http.patch(
        Uri.parse(url),
        headers: await _headers(),
        body: jsonEncode(body),
      );
      return _handle(res, fromJson);
    } catch (e) {
      return ApiResponse(success: false, message: e.toString());
    }
  }

  static Future<ApiResponse<T>> delete<T>(
    String url,
    T Function(dynamic) fromJson,
  ) async {
    try {
      final res = await http.delete(
        Uri.parse(url),
        headers: await _headers(),
      );
      return _handle(res, fromJson);
    } catch (e) {
      return ApiResponse(success: false, message: e.toString());
    }
  }

  static Future<ApiResponse<T>> uploadFiles<T>(
    String url,
    List<File> files,
    String fieldName,
    T Function(dynamic) fromJson,
  ) async {
    try {
      final token = await SecureStorage.getAccessToken();
      final request = http.MultipartRequest('POST', Uri.parse(url));
      if (token != null) {
        request.headers['Authorization'] = 'Bearer $token';
      }
      for (final file in files) {
        request.files.add(await http.MultipartFile.fromPath(fieldName, file.path));
      }
      final streamedRes = await request.send();
      final res = await http.Response.fromStream(streamedRes);
      return _handle(res, fromJson);
    } catch (e) {
      return ApiResponse(success: false, message: e.toString());
    }
  }

  static ApiResponse<T> _handle<T>(
    http.Response res,
    T Function(dynamic) fromJson,
  ) {
    try {
      final json = jsonDecode(res.body);
      final success = json['success'] ?? (res.statusCode >= 200 && res.statusCode < 300);
      final message = json['message'] ?? '';
      final data = json['data'];
      if (success && data != null) {
        return ApiResponse(
          success: true,
          message: message,
          data: fromJson(data),
        );
      }
      return ApiResponse(success: success, message: message);
    } catch (e) {
      return ApiResponse(
        success: false,
        message: 'Failed to parse response: $e',
      );
    }
  }
}
