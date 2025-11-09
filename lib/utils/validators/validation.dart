class Validation {
  Validation._(); // private constructor

  /// ---------------------------
  /// Email
  /// ---------------------------
  static bool isEmail(String? email) {
    if (email == null || email.isEmpty) return false;
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return regex.hasMatch(email);
  }

  /// ---------------------------
  /// Password
  /// ---------------------------
  static bool isPasswordStrong(String? password) {
    if (password == null || password.isEmpty) return false;
    // Minimum 8 characters, at least one uppercase, one lowercase, one number, one special char
    final regex = RegExp(
      r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$',
    );
    return regex.hasMatch(password);
  }

  /// Minimum length password
  static bool isPasswordValidLength(String? password, {int minLength = 6}) {
    if (password == null) return false;
    return password.length >= minLength;
  }

  /// ---------------------------
  /// Phone number
  /// ---------------------------
  static bool isPhoneNumber(String? phone) {
    if (phone == null || phone.isEmpty) return false;
    // Example: Nepali 10-digit numbers starting with 9
    final regex = RegExp(r'^9\d{9}$');
    return regex.hasMatch(phone);
  }

  /// ---------------------------
  /// Name / Username
  /// ---------------------------
  static bool isNameValid(String? name) {
    if (name == null || name.isEmpty) return false;
    final regex = RegExp(
      r"^[a-zA-Z\s]{2,50}$",
    ); // only letters & spaces, 2-50 chars
    return regex.hasMatch(name);
  }

  static bool isUsernameValid(String? username) {
    if (username == null || username.isEmpty) return false;
    final regex = RegExp(
      r'^[a-zA-Z0-9._]{3,20}$',
    ); // letters, numbers, dot, underscore
    return regex.hasMatch(username);
  }

  /// ---------------------------
  /// URL
  /// ---------------------------
  static bool isUrl(String? url) {
    if (url == null || url.isEmpty) return false;
    final regex = RegExp(
      r'^(https?:\/\/)?([\w-]+(\.[\w-]+)+)([\w.,@?^=%&:/~+#-]*[\w@?^=%&/~+#-])?$',
    );
    return regex.hasMatch(url);
  }

  /// ---------------------------
  /// Number range
  /// ---------------------------
  static bool isNumberInRange(
    num value, {
    num min = 0,
    num max = double.infinity,
  }) {
    return value >= min && value <= max;
  }

  /// ---------------------------
  /// Null / Empty checks
  /// ---------------------------
  static bool isNullOrEmpty(String? value) =>
      value == null || value.trim().isEmpty;

  static bool isNotNullOrEmpty(String? value) => !isNullOrEmpty(value);
}
