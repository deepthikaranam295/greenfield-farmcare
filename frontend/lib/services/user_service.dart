import '../core/constants/api_constants.dart';
import '../models/user_model.dart';
import 'api_service.dart';

class UserService {
  static Future<ApiResponse<List<UserModel>>> getUsers() {
    return ApiService.get(
      ApiConstants.users,
      (data) => (data as List).map((e) => UserModel.fromJson(e)).toList(),
    );
  }

  static Future<ApiResponse<UserModel>> getUser(String id) {
    return ApiService.get(
      '${ApiConstants.users}/$id',
      (data) => UserModel.fromJson(data),
    );
  }

  static Future<ApiResponse<UserModel>> createUser(UserModel user) {
    return ApiService.post(
      ApiConstants.users,
      user.toJson(),
      (data) => UserModel.fromJson(data),
    );
  }

  static Future<ApiResponse<UserModel>> updateUser(
      String id, Map<String, dynamic> data) {
    return ApiService.put(
      '${ApiConstants.users}/$id',
      data,
      (d) => UserModel.fromJson(d),
    );
  }

  static Future<ApiResponse<void>> deactivateUser(String id) {
    return ApiService.delete(
      '${ApiConstants.users}/$id',
      (_) {},
    );
  }
}
