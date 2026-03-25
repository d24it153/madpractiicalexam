import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    if (kIsWeb) return;
    try {
      const AndroidInitializationSettings androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');
      const InitializationSettings initSettings = InitializationSettings(android: androidSettings);
      await _notificationsPlugin.initialize(settings: initSettings);
    } catch (e) {
      debugPrint("Notification init failed: \$e");
    }
  }

  static Future<void> showNotification({required String title, required String body}) async {
    if (kIsWeb) return;
    try {
      const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
        'loyalty_channel_id',
        'Loyalty Notifications',
        importance: Importance.max,
        priority: Priority.high,
      );
      const NotificationDetails details = NotificationDetails(android: androidDetails);
      
      await _notificationsPlugin.show(
        id: 0,
        title: title,
        body: body,
        notificationDetails: details,
      );
    } catch (e) {
       debugPrint("Notification failed: \$e");
    }
  }
}
