import '../core/constants/api_constants.dart';
import '../models/farm_model.dart';
import 'api_service.dart';

class FarmService {
  static Future<ApiResponse<List<FarmModel>>> getFarms() {
    return ApiService.get(
      ApiConstants.farms,
      (data) => (data as List).map((e) => FarmModel.fromJson(e)).toList(),
    );
  }

  static Future<ApiResponse<List<FarmModel>>> getMyFarms() {
    return ApiService.get(
      ApiConstants.myFarms,
      (data) => (data as List).map((e) => FarmModel.fromJson(e)).toList(),
    );
  }

  static Future<ApiResponse<FarmModel>> getFarm(String id) {
    return ApiService.get(
      '${ApiConstants.farms}/$id',
      (data) => FarmModel.fromJson(data),
    );
  }

  static Future<ApiResponse<FarmModel>> createFarm(FarmModel farm) {
    return ApiService.post(
      ApiConstants.farms,
      farm.toJson(),
      (data) => FarmModel.fromJson(data),
    );
  }

  static Future<ApiResponse<FarmModel>> updateFarm(
      String id, FarmModel farm) {
    return ApiService.put(
      '${ApiConstants.farms}/$id',
      farm.toJson(),
      (data) => FarmModel.fromJson(data),
    );
  }

  static Future<ApiResponse<FarmModel>> updateFarmStatus(
      String id, String status) {
    return ApiService.patch(
      '${ApiConstants.farms}/$id/status',
      {'status': status},
      (data) => FarmModel.fromJson(data),
    );
  }
}
