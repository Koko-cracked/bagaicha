import 'dart:math';
import 'package:intl/intl.dart';

class Formatter {
  Formatter._(); // private constructor

  /// ---------------------------
  /// Numbers
  /// ---------------------------

  // Add thousand separators
  static String formatNumber(num value, {int decimalDigits = 0}) {
    final formatter = NumberFormat.decimalPattern();
    return formatter.format(value.toDouble());
  }

  // Format as currency (default: USD)
  static String formatCurrency(
    num value, {
    String locale = 'en_US',
    String symbol = '\$',
    int decimalDigits = 2,
  }) {
    final formatter = NumberFormat.currency(
      locale: locale,
      symbol: symbol,
      decimalDigits: decimalDigits,
    );
    return formatter.format(value);
  }

  // Format as Nepalese Rupees
  static String formatNPR(num value, {int decimalDigits = 0}) {
    final formatter = NumberFormat.currency(
      locale: 'en_NP',
      symbol: 'Rs ',
      decimalDigits: decimalDigits,
    );
    return formatter.format(value);
  }

  // Format as percentage
  static String formatPercentage(double value, {int decimalDigits = 2}) {
    final formatter = NumberFormat("##0.${'0' * decimalDigits}%", "en_US");
    return formatter.format(value);
  }

  // Number with suffix (K, M, B)
  static String formatNumberWithSuffix(num value) {
    if (value >= 1e9) return "${(value / 1e9).toStringAsFixed(1)}B";
    if (value >= 1e6) return "${(value / 1e6).toStringAsFixed(1)}M";
    if (value >= 1e3) return "${(value / 1e3).toStringAsFixed(1)}K";
    return value.toString();
  }

  /// ---------------------------
  /// Dates & Times
  /// ---------------------------

  // Format DateTime to string
  static String formatDate(DateTime date, {String pattern = 'yyyy-MM-dd'}) {
    return DateFormat(pattern).format(date);
  }

  // Format DateTime to readable time
  static String formatTime(DateTime date, {String pattern = 'hh:mm a'}) {
    return DateFormat(pattern).format(date);
  }

  // Format full date & time
  static String formatFullDateTime(
    DateTime date, {
    String pattern = 'yyyy-MM-dd HH:mm:ss',
  }) {
    return DateFormat(pattern).format(date);
  }

  // Parse string to DateTime safely
  static DateTime? parseDate(
    String dateString, {
    String pattern = 'yyyy-MM-dd',
  }) {
    try {
      return DateFormat(pattern).parse(dateString);
    } catch (e) {
      print("Error parsing date: $e");
      return null;
    }
  }

  // Relative time: "2 minutes ago"
  static String timeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inSeconds < 60) return "${difference.inSeconds}s ago";
    if (difference.inMinutes < 60) return "${difference.inMinutes}m ago";
    if (difference.inHours < 24) return "${difference.inHours}h ago";
    if (difference.inDays < 7) return "${difference.inDays}d ago";
    if (difference.inDays < 30)
      return "${(difference.inDays / 7).floor()}w ago";
    if (difference.inDays < 365)
      return "${(difference.inDays / 30).floor()}mo ago";
    return "${(difference.inDays / 365).floor()}y ago";
  }

  /// ---------------------------
  /// Strings
  /// ---------------------------

  static String capitalize(String text) {
    if (text.isEmpty) return '';
    return text[0].toUpperCase() + text.substring(1);
  }

  static String toUpperCase(String text) => text.toUpperCase();
  static String toLowerCase(String text) => text.toLowerCase();
  static String trim(String text) => text.trim();

  /// ---------------------------
  /// Phone numbers
  /// ---------------------------

  static String formatPhoneNumber(String phone) {
    final digits = phone.replaceAll(RegExp(r'\D'), '');
    if (digits.length == 10) {
      return '(${digits.substring(0, 3)}) ${digits.substring(3, 6)}-${digits.substring(6)}';
    }
    return phone;
  }

  /// ---------------------------
  /// Validation
  /// ---------------------------

  static bool isValidEmail(String email) {
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(email);
  }

  static bool isValidUrl(String url) {
    final regex = RegExp(
      r'^(https?:\/\/)?([\w-]+(\.[\w-]+)+)([\w.,@?^=%&:/~+#-]*[\w@?^=%&/~+#-])?$',
    );
    return regex.hasMatch(url);
  }

  /// ---------------------------
  /// Miscellaneous
  /// ---------------------------

  static double roundDouble(double value, int places) {
    final mod = pow(10.0, places);
    return ((value * mod).round().toDouble() / mod);
  }
}
