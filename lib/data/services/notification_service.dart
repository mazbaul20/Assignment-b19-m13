import '../../main.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import '../../presentation/features/home/screens/task_list_screen.dart';

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('Background Message: ${message.notification?.title}');
}

class NotificationService {
  NotificationService._();
  static final NotificationService instance = NotificationService._();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotifications =
      FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'high_importance_channel',
    'High Importance Notifications',
    description: 'Used for task updates and reminders.',
    importance: Importance.high,
  );

  Future<void> init() async {
    // ১. Permission চাওয়া
    final settings = await _messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    debugPrint('Permission status: ${settings.authorizationStatus}');

    // ২. Local Notification Initialize (Foreground ক্লিক হ্যান্ডলিংসহ)
    const initSettings = InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        // Foreground-এ আসা লোকাল নোটিফিকেশনে ক্লিক করলে এখানে আসবে
        _navigateToTaskList(taskId: response.payload);
      },
    );

    // ৩. Android Notification Channel তৈরি
    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(_channel);

    // ৪. FCM Token সংগ্রহ
    // ignore: deprecated_member_use
    final token = await _messaging.getToken();
    debugPrint('FCM Token: $token');

    // ৫. Foreground: অ্যাপ খোলা অবস্থায় FCM এলে Local Notification দেখানো
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final notification = message.notification;
      if (notification == null) return;

      showLocalNotification(
        id: notification.hashCode,
        title: notification.title ?? 'New Task',
        body: notification.body ?? '',
        payload: message.data['taskId']?.toString(),
      );
    });

    // ৬. Background: মিনিমাইজ অবস্থায় নোটিফিকেশনে ক্লিক করলে
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      _navigateToTaskList(taskId: message.data['taskId']?.toString());
    });

    // ৭. Terminated: অ্যাপ বন্ধ থাকা অবস্থায় নোটিফিকেশনে ক্লিক করে খুললে
    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _navigateToTaskList(taskId: initialMessage.data['taskId']?.toString());
      });
    }
  }

  Future<void> showLocalNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    final androidDetails = AndroidNotificationDetails(
      _channel.id,
      _channel.name,
      channelDescription: _channel.description,
      importance: Importance.high,
      priority: Priority.high,
    );

    await _localNotifications.show(
      id,
      title,
      body,
      NotificationDetails(android: androidDetails),
      payload: payload,
    );
  }

  void _navigateToTaskList({String? taskId}) {
    debugPrint('Notification tapped! taskId: $taskId');

    navigatorKey.currentState?.push(
      MaterialPageRoute(builder: (_) => const TaskListScreen()),
    );
  }
}
