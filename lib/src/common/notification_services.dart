import 'dart:convert';
import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';

import 'utils/constant.dart';
import 'utils/functions.dart';

class NotificationService {
  Future initialize() async {
    await Firebase.initializeApp();
    FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      carPlay: true,
    );

    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance_channel',
      'channel_name',
      description: 'This channel is used for important notifications.',
      importance: Importance.max,
      enableVibration: true,
      playSound: true,
      enableLights: true,
    );
    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
          alert: true,
          badge: true,
          sound: true,
        );

    FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);

    flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >()
        ?.requestPermissions(
          sound: true,
          badge: true,
          alert: true,
          critical: true,
          provisional: true,
        );
    // initializeNotification();
  }
}

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

void initializeNotification() async {
  const androidSettings = AndroidInitializationSettings(
    Constant.notificationTransparentIcon,
  );
  const iosSettings = DarwinInitializationSettings(
    requestSoundPermission: true,
    requestBadgePermission: true,
    requestAlertPermission: true,
    requestCriticalPermission: true,
    requestProvisionalPermission: true,
    defaultPresentSound: true,
  );

  const settings = InitializationSettings(
    android: androidSettings,
    iOS: iosSettings,
  );

  FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
    debugPrint("App in Foreground");
    debugPrint("Data: ${message.data}");

    if (message.data['bannerUrl'] != null && message.data['bannerUrl'] != '') {
      imageNotification(message);
    } else {
      showInstantNotification(message);
      debugPrint("Schedule date time blank frgrnd");
    }
  });

  setupInteractedMessage();
  await flutterLocalNotificationsPlugin.initialize(
    settings,
    onDidReceiveNotificationResponse: notificationOnTap,
    onDidReceiveBackgroundNotificationResponse: notificationOnTap,
  );

  getToken();
}

@pragma('vm:entry-point')
Future<void> setupInteractedMessage() async {
  final details = await flutterLocalNotificationsPlugin
      .getNotificationAppLaunchDetails();
  try {
    if (details != null && details.didNotificationLaunchApp) {
      final payloadString = details.notificationResponse?.payload;
      if (payloadString != null) {
        Map<String, dynamic> data = jsonDecode(payloadString);

        if (details.notificationResponse?.actionId == 'call_id_1') {
          // Handle call
        } else {
          // String? route = data['url'];
          // Navigate to URL
        }
      }
    }
  } catch (e) {
    debugPrint("setupInteractedMessage error: ${e.toString()}");
  }
}

@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();
  debugPrint("bannerUrl:-${message.data['bannerUrl']}");

  if (message.data['bannerUrl'] != null && message.data['bannerUrl'] != '') {
    imageNotification(message);
  } else {
    showInstantNotification(message);
    debugPrint("Schedule time blank bg");
  }
}

Future notificationOnTap(NotificationResponse notificationResponse) async {
  try {
    if (notificationResponse.payload != null) {
      debugPrint('notificationOnTap: ${notificationResponse.payload}');
      // Process payload
    }
  } catch (e) {
    debugPrint('notificationOnTap error: ${e.toString()}');
  }
}

void onDidReceiveLocalNotificationiOS(
  int id,
  String? title,
  String? body,
  String? payload,
) async {
  debugPrint("iOS notification: $payload");
  try {
    if (payload != null) {
      Map<String, dynamic> data = jsonDecode(payload);
      // Handle notification tap
    }
  } catch (e) {
    debugPrint('onDidReceiveLocalNotificationiOS error: ${e.toString()}');
  }
}

getToken() async {
  try {
    FirebaseMessaging.instance
        .getToken()
        .then((value) async {
          getLog(value, "FCM Token generated");
        })
        .catchError((e) {
          debugPrint("FCM Token error: $e");
        });
  } catch (e) {
    getLog(e.toString(), "getToken Error");
  }
}

AndroidNotificationDetails buildAndroidNotificationDetails({
  required String? title,
  required String? body,
  BigPictureStyleInformation? bigPictureStyle,
  bool fullScreen = false,
}) {
  return AndroidNotificationDetails(
    'high_importance_channel',
    'channel_name',
    channelDescription: 'Important notifications',
    fullScreenIntent: fullScreen,
    importance: Importance.max,
    priority: Priority.high,
    playSound: true,
    enableLights: true,
    enableVibration: true,
    groupKey: Constant.companyName,
    setAsGroupSummary: true,
    visibility: NotificationVisibility.public,
    styleInformation:
        bigPictureStyle ??
        BigTextStyleInformation(
          '',
          contentTitle: title,
          summaryText: 'Tap to View',
          htmlFormatContent: true,
          htmlFormatTitle: true,
          htmlFormatSummaryText: true,
          htmlFormatContentTitle: true,
          htmlFormatBigText: true,
        ),
    icon: Constant.notificationTransparentIcon,
  );
}

Future<void> imageNotification(RemoteMessage message) async {
  final int notificationId = DateTime.now().millisecondsSinceEpoch.remainder(
    100000,
  );

  String? imagePath;
  try {
    if (message.data['bannerUrl'] != null &&
        message.data['bannerUrl'].isNotEmpty) {
      final response = await http.get(Uri.parse(message.data['bannerUrl']));
      final directory = await getApplicationDocumentsDirectory();
      final filePath = '${directory.path}/big_picture.jpg';
      final file = File(filePath);
      await file.writeAsBytes(response.bodyBytes);
      imagePath = filePath;
    }
  } catch (e) {
    debugPrint('Failed to download image: $e');
  }

  final bigPicture = BigPictureStyleInformation(
    imagePath != null
        ? FilePathAndroidBitmap(imagePath)
        : const DrawableResourceAndroidBitmap("@mipmap/ic_launcher"),
    largeIcon: imagePath != null
        ? FilePathAndroidBitmap(imagePath)
        : const DrawableResourceAndroidBitmap("@mipmap/ic_launcher"),
    contentTitle: message.data['title'],
    summaryText: message.data['body'],
    htmlFormatContent: true,
    htmlFormatContentTitle: true,
  );

  final android = buildAndroidNotificationDetails(
    title: message.data['title'],
    body: message.data['body'],
    bigPictureStyle: bigPicture,
  );

  const iOS = DarwinNotificationDetails();

  await flutterLocalNotificationsPlugin.show(
    notificationId,
    message.data['title'],
    message.data['body'],
    NotificationDetails(android: android, iOS: iOS),
    payload: jsonEncode(message.data),
  );
}

void showInstantNotification(RemoteMessage message) {
  final int notificationId = DateTime.now().millisecondsSinceEpoch.remainder(
    100000,
  );

  debugPrint(message.toString());
  final android = buildAndroidNotificationDetails(
    title: message.data['title'],
    body: message.data['body'],
    fullScreen: true,
  );

  const iOS = DarwinNotificationDetails(
    presentSound: true,
    presentAlert: true,
    presentBadge: true,
  );

  flutterLocalNotificationsPlugin.show(
    notificationId,
    message.data['title'],
    message.data['body'],
    NotificationDetails(android: android, iOS: iOS),
    payload: jsonEncode(message.data),
  );
}

//----Cancel Active Notification----//
Future cancelNotification({int? id}) async {
  if (id != null) {
    await flutterLocalNotificationsPlugin.cancel(id);
  } else {
    await flutterLocalNotificationsPlugin.cancelAll();
  }
}
