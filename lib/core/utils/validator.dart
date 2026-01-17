/// Validator - Utility class để validate input
///
/// Chứa các hàm validation cho email, password, message, etc.
class Validator {
  // Private constructor để prevent instantiation
  Validator._();

  static bool isValidEmail(String email) {
    if (email.isEmpty) return false;

    // RegEx pattern cho email
    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    return emailRegex.hasMatch(email);
  }

  static bool isValidPassword(String password) {
    if (password.isEmpty) return false;
    return password.length >= 6;
  }

  static bool isStrongPassword(String password) {
    if (password.isEmpty || password.length < 8) return false;

    // Check có chữ hoa
    final hasUpperCase = password.contains(RegExp(r'[A-Z]'));
    // Check có chữ thường
    final hasLowerCase = password.contains(RegExp(r'[a-z]'));
    // Check có số
    final hasDigit = password.contains(RegExp(r'[0-9]'));
    // Check có ký tự đặc biệt
    final hasSpecialChar = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));

    return hasUpperCase && hasLowerCase && hasDigit && hasSpecialChar;
  }

  /// Validate message content
  static bool isValidMessage(String message) {
    return message.trim().isNotEmpty;
  }

  /// Validate tên người dùng
  static bool isValidName(String name) {
    final trimmedName = name.trim();
    return trimmedName.isNotEmpty &&
        trimmedName.length >= 2 &&
        trimmedName.length <= 50;
  }

  static String? validateEmail(String email) {
    if (email.isEmpty) {
      return 'Email không được để trống';
    }
    if (!isValidEmail(email)) {
      return 'Email không hợp lệ';
    }
    return null;
  }

  static String? validatePassword(String password) {
    if (password.isEmpty) {
      return 'Mật khẩu không được để trống';
    }
    if (!isValidPassword(password)) {
      return 'Mật khẩu phải có ít nhất 6 ký tự';
    }
    return null;
  }

  static String? validateMessage(String message) {
    if (!isValidMessage(message)) {
      return 'Tin nhắn không được để trống';
    }
    return null;
  }
}
