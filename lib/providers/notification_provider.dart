import 'package:flutter/foundation.dart';
import '../models/notification_item.dart';
import '../data/mock_data.dart';

class NotificationProvider extends ChangeNotifier {
  final List<NotificationItem> _notifications = List.from(mockNotifications);

  List<NotificationItem> get notifications => _notifications;

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  void markAllAsRead() {
    for (var n in _notifications) {
      n.isRead = true;
    }
    notifyListeners();
  }

  void removeNotification(String id) {
    _notifications.removeWhere((n) => n.id == id);
    notifyListeners();
  }

  void clearAll() {
    _notifications.clear();
    notifyListeners();
  }
}
