import 'dart:io';
import '../core/constants/api_constants.dart';
import '../models/farm_camera_model.dart';
import 'api_service.dart';

class CameraService {
  static Future<ApiResponse<List<FarmCameraModel>>> getCamerasByFarm(
      String farmId) {
    return ApiService.get(
      '${ApiConstants.cameras}/farm/$farmId',
      (data) =>
          (data as List).map((e) => FarmCameraModel.fromJson(e)).toList(),
    );
  }

  static Future<ApiResponse<FarmCameraModel>> addCamera(
      FarmCameraModel camera) {
    return ApiService.post(
      ApiConstants.cameras,
      camera.toJson(),
      (data) => FarmCameraModel.fromJson(data),
    );
  }

  static Future<ApiResponse<FarmCameraModel>> updateCamera(
      String id, FarmCameraModel camera) {
    return ApiService.put(
      '${ApiConstants.cameras}/$id',
      camera.toJson(),
      (data) => FarmCameraModel.fromJson(data),
    );
  }

  static Future<ApiResponse<FarmCameraModel>> uploadSnapshot(
      String id, File snapshot) {
    return ApiService.uploadFiles(
      '${ApiConstants.cameras}/$id/snapshot',
      [snapshot],
      'file',
      (data) => FarmCameraModel.fromJson(data),
    );
  }

  static Future<ApiResponse<void>> deleteCamera(String id) {
    return ApiService.delete(
      '${ApiConstants.cameras}/$id',
      (_) {},
    );
  }
}
