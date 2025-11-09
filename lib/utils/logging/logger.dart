import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';

class AppLogger {
  AppLogger._(); // private constructor

  /// ---------------------------
  /// Debug Logs
  /// ---------------------------
  static void d(String message, {String? tag}) {
    if (kDebugMode) {
      final logTag = tag ?? "DEBUG";
      developer.log(message, name: logTag, level: 0);
      print("[DEBUG] ${logTag}: $message");
    }
  }

  /// ---------------------------
  /// Info Logs
  /// ---------------------------
  static void i(String message, {String? tag}) {
    if (kDebugMode) {
      final logTag = tag ?? "INFO";
      developer.log(message, name: logTag, level: 1);
      print("[INFO] ${logTag}: $message");
    }
  }

  /// ---------------------------
  /// Warning Logs
  /// ---------------------------
  static void w(String message, {String? tag}) {
    if (kDebugMode) {
      final logTag = tag ?? "WARN";
      developer.log(message, name: logTag, level: 900);
      print("[WARN] ${logTag}: $message");
    }
  }

  /// ---------------------------
  /// Error Logs
  /// ---------------------------
  static void e(
    String message, {
    String? tag,
    Object? error,
    StackTrace? stackTrace,
  }) {
    final logTag = tag ?? "ERROR";
    developer.log(
      message,
      name: logTag,
      error: error,
      stackTrace: stackTrace,
      level: 1000,
    );
    if (kDebugMode) {
      print("[ERROR] ${logTag}: $message");
      if (error != null) print("Error: $error");
      if (stackTrace != null) print(stackTrace);
    }
  }

  /// ---------------------------
  /// General log with custom level
  /// ---------------------------
  static void log(String message, {String? tag, int level = 0}) {
    final logTag = tag ?? "LOG";
    developer.log(message, name: logTag, level: level);
    if (kDebugMode) print("[LOG-$level] ${logTag}: $message");
  }
}
