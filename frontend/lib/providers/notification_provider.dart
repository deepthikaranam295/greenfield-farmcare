import 'package:flutter/material.dart';
import '../models/notification_model.dart';
import '../services/notification_service.dart';

class NotificationProvider extends ChangeNotifier {
  List<NotificationModel> _notifications = [];
  bool _isLoading = false;
  String? _error;

  List<NotificationModel> get notifications => _notifications;
  bool get isLoading => _isLoading;
  String? get error => _error;
  int get unreadCount =>
      _notifications.where((n) => n.status == 'SENT').length;

  Future<void> loadNotifications() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    final res = await NotificationService.getMyNotifications();

    if (res.success && res.data != null) {
      _notifications = res.data!;
    } else {
      _error = res.message;
    }

    _isLoading = false;
    notifyListeners();
  }
}
