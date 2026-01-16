import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String fcmTokenPrefKey = 'fcm_device_token';

Future<String?> getFcmToken() async {
  return FirebaseMessaging.instance.getToken();
}

Future<void> syncFcmToken({String? token, bool force = false}) async {
  final prefs = await SharedPreferences.getInstance();
  final latestToken = token ?? await getFcmToken();
  if (latestToken == null || latestToken.isEmpty) {
    return;
  }

  final previousToken = prefs.getString(fcmTokenPrefKey);
  if (!force && latestToken == previousToken) {
    return;
  }

  await prefs.setString(fcmTokenPrefKey, latestToken);
}
