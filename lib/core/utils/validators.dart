/// Validators - Core utilities for input validation
class Validators {
  Validators._();

  /// Email validation regex
  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );

  /// Validate email format
  static bool isValidEmail(String email) {
    if (email.isEmpty) return false;
    return _emailRegex.hasMatch(email);
  }

  /// Validate password strength
  /// Requirements:
  /// - At least 6 characters
  /// - Contains at least one letter
  /// - Contains at least one number
  static bool isValidPassword(String password) {
    if (password.isEmpty) return false;
    if (password.length < 6) return false;

    // Check for at least one letter
    if (!password.contains(RegExp(r'[a-zA-Z]'))) return false;

    // Check for at least one number
    if (!password.contains(RegExp(r'[0-9]'))) return false;

    return true;
  }

  /// Get password validation error message
  static String? getPasswordError(String password) {
    if (password.isEmpty) {
      return 'Mật khẩu không được để trống';
    }
    if (password.length < 6) {
      return 'Mật khẩu phải có ít nhất 6 ký tự';
    }
    if (!password.contains(RegExp(r'[a-zA-Z]'))) {
      return 'Mật khẩu phải chứa ít nhất một chữ cái';
    }
    if (!password.contains(RegExp(r'[0-9]'))) {
      return 'Mật khẩu phải chứa ít nhất một chữ số';
    }
    return null;
  }

  /// Validate display name
  static bool isValidDisplayName(String name) {
    if (name.isEmpty) return false;
    if (name.length < 2) return false;
    if (name.length > 50) return false;
    return true;
  }

  /// Get display name validation error
  static String? getDisplayNameError(String name) {
    if (name.isEmpty) {
      return 'Tên hiển thị không được để trống';
    }
    if (name.length < 2) {
      return 'Tên hiển thị phải có ít nhất 2 ký tự';
    }
    if (name.length > 50) {
      return 'Tên hiển thị phải ít hơn 50 ký tự';
    }
    return null;
  }
}
