import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:vibration/vibration.dart';

class DeviceUtility {
  DeviceUtility._(); // private constructor

  /// ---------------------------
  /// Screen dimensions
  /// ---------------------------
  static double screenWidth(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double screenHeight(BuildContext context) =>
      MediaQuery.of(context).size.height;

  static Size screenSize(BuildContext context) => MediaQuery.of(context).size;

  static double safeHeight(BuildContext context, double percent) =>
      screenHeight(context) * percent;

  static double safeWidth(BuildContext context, double percent) =>
      screenWidth(context) * percent;

  /// ---------------------------
  /// Orientation
  /// ---------------------------
  static bool isPortrait(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.portrait;

  static bool isLandscape(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.landscape;

  static Future setPortraitOrientation() =>
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.portraitDown,
      ]);

  static Future setLandscapeOrientation() =>
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);

  static Future setFullScreen() =>
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

  /// ---------------------------
  /// Status bar & navigation
  /// ---------------------------
  static Future<void> setStatusBarColor(
    Color color, {
    Brightness? brightness,
  }) async {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: color,
        statusBarIconBrightness: brightness ?? Brightness.light,
      ),
    );
  }

  static Future hideStatusBar() =>
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: []);

  static Future showStatusBar() => SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: SystemUiOverlay.values,
  );

  static double getStatusBarHeight(BuildContext context) =>
      MediaQuery.of(context).padding.top;

  static double getBottomNavigationBarHeight(BuildContext context) =>
      MediaQuery.of(context).padding.bottom;

  static double getAppBarHeight() => kToolbarHeight;

  /// ---------------------------
  /// Keyboard
  /// ---------------------------
  static void hideKeyboard(BuildContext context) =>
      FocusScope.of(context).unfocus();

  static bool isKeyboardVisible(BuildContext context) =>
      MediaQuery.of(context).viewInsets.bottom > 0;

  static double getKeyboardHeight(BuildContext context) =>
      MediaQuery.of(context).viewInsets.bottom;

  /// ---------------------------
  /// Device info
  /// ---------------------------
  static bool isPhysicalDevice() =>
      !kIsWeb && (Platform.isAndroid || Platform.isIOS);

  static double getPixelRatio(BuildContext context) =>
      MediaQuery.of(context).devicePixelRatio;

  /// ---------------------------
  /// Haptic / Vibration
  /// ---------------------------
  static Future<void> vibrate({int duration = 100}) async {
    if (await Vibration.hasVibrator()) {
      Vibration.vibrate(duration: duration);
    }
  }

  /// ---------------------------
  /// Connectivity
  /// ---------------------------
  static Future<bool> hasInternetConnection() async {
    try {
      final connectivityResult = await Connectivity().checkConnectivity();
      return connectivityResult != ConnectivityResult.none;
    } catch (e) {
      // fallback in case of error
      if (kDebugMode) {
        print("Error checking internet: $e");
      }
      return false;
    }
  }

  /// ---------------------------
  /// URL launcher
  /// ---------------------------
  static Future<void> launchUrlExternal(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }
}
