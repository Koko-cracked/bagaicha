import 'dart:math';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';

class HelperFunctions {
  /// ---------------------------
  /// Snackbar / Toast
  /// ---------------------------
  static void showSnackBar(
    BuildContext context, {
    required String message,
    Color backgroundColor = Colors.black87,
    Duration duration = const Duration(seconds: 2),
  }) {
    final snackBar = SnackBar(
      content: Text(message),
      backgroundColor: backgroundColor,
      duration: duration,
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  /// ---------------------------
  /// Dialogs / Alerts
  /// ---------------------------
  static Future<void> showAlertDialog(
    BuildContext context, {
    String title = "Alert",
    required String message,
    String confirmText = "OK",
    VoidCallback? onConfirm,
    bool barrierDismissible = true,
  }) async {
    return showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              if (onConfirm != null) onConfirm();
            },
            child: Text(confirmText),
          ),
        ],
      ),
    );
  }

  /// ---------------------------
  /// Clipboard helpers
  /// ---------------------------
  static Future<void> copyToClipboard(String text) async {
    await Clipboard.setData(ClipboardData(text: text));
  }

  static Future<String?> getFromClipboard() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    return data?.text;
  }

  /// ---------------------------
  /// Validators
  /// ---------------------------
  String? requiredValidator(String? v) {
    if (v == null || v.trim().isEmpty) return 'Required';
    return null;
  }

  String? emailValidator(String? v) {
    if (v == null || v.trim().isEmpty) return 'Required';
    final email = v.trim();
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(email)) return 'Invalid email';
    return null;
  }

  String? passwordValidator(String? v) {
    if (v == null || v.isEmpty) return 'Required';
    if (v.length < 6) return 'At least 6 characters';
    return null;
  }

  String? confirmPasswordValidator(String? v, String? password) {
    if (v == null || v.isEmpty) return 'Required';
    if (v != password) return 'Passwords do not match';
    return null;
  }

  /// ---------------------------
  /// Async helpers
  /// ---------------------------
  static Future<void> safeAsync(Future<void> Function() func) async {
    try {
      await func();
    } catch (e, stack) {
      debugPrint("Error in safeAsync: $e");
      debugPrint(stack.toString());
    }
  }

  /// Delay / wait helper
  static Future<void> delay(int milliseconds) =>
      Future.delayed(Duration(milliseconds: milliseconds));

  /// Debounce helper
  static Function debounce(
    Function func, [
    Duration delay = const Duration(milliseconds: 500),
  ]) {
    Timer? timer;
    return (List<dynamic> args) {
      timer?.cancel();
      timer = Timer(delay, () => Function.apply(func, args));
    };
  }

  /// ---------------------------
  /// Random IDs / UUID
  /// ---------------------------
  static String generateRandomId({int length = 12}) {
    const chars = 'abcdefghijklmnopqrstuvwxyz0123456789';
    final rand = Random();
    return List.generate(
      length,
      (index) => chars[rand.nextInt(chars.length)],
    ).join();
  }

  static String generateUUID() {
    var uuid = const Uuid();
    return uuid.v4();
  }

  /// ---------------------------
  /// Miscellaneous
  /// ---------------------------
  static bool isNullOrEmpty(String? value) => value == null || value.isEmpty;

  static bool isNotNullOrEmpty(String? value) => !isNullOrEmpty(value);

  static T? firstOrNull<T>(List<T>? list) =>
      (list != null && list.isNotEmpty) ? list.first : null;

  static T? lastOrNull<T>(List<T>? list) =>
      (list != null && list.isNotEmpty) ? list.last : null;
  static bool isDarkMode(BuildContext context) {
    return Theme.of(context).brightness == Brightness.dark;
  }
}
