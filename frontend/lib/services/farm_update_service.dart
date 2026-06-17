import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import '../core/constants/api_constants.dart';
import '../models/farm_update_model.dart';
import 'api_service.dart';
import 'dio_service.dart';

class FarmUpdateService {
  static Future<ApiResponse<List<FarmUpdateModel>>> getUpdatesByFarm(
      String farmId) {
    return ApiService.get(
      '${ApiConstants.farmUpdates}/farm/$farmId',
      (data) =>
          (data as List).map((e) => FarmUpdateModel.fromJson(e)).toList(),
    );
  }

  static Future<ApiResponse<FarmUpdateModel>> getUpdate(String id) {
    return ApiService.get(
      '${ApiConstants.farmUpdates}/$id',
      (data) => FarmUpdateModel.fromJson(data),
    );
  }

  // Backend uses multipart/form-data: JSON part "update" + optional file parts "photos"
  static Future<ApiResponse<FarmUpdateModel>> createUpdate(
    FarmUpdateModel update, {
    List<File> photos = const [],
  }) async {
    final parts = <String, dynamic>{
      'update': MultipartFile.fromString(
        jsonEncode(update.toJson()),
        contentType: DioMediaType.parse('application/json'),
      ),
    };

    if (photos.isNotEmpty) {
      parts['photos'] = [
        for (final f in photos)
          await MultipartFile.fromFile(f.path,
              filename: f.path.split('/').last),
      ];
    }

    return DioService.postMultipart(
      '/farm-updates',
      FormData.fromMap(parts),
      (data) => FarmUpdateModel.fromJson(data),
    );
  }
}
