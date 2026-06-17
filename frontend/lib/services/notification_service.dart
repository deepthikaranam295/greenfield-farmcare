import '../core/constants/api_constants.dart';
import '../models/notification_model.dart';
import 'api_service.dart';

class NotificationService {
  // GET /api/v1/notifications/my — every authenticated user sees their own
  static Future<ApiResponse<List<NotificationModel>>> getMyNotifications() {
    return ApiService.get(
      ApiConstants.myNotifications,
      (data) =>
          (data as List).map((e) => NotificationModel.fromJson(e)).toList(),
    );
  }
}
