import 'package:intl/intl.dart';

/// DateFormatter - Utility class để format ngày giờ
///
/// Sử dụng package `intl` để format theo locale
class DateFormatter {
  // Private constructor để prevent instantiation
  DateFormatter._();

  static String formatTime(DateTime dateTime) {
    return DateFormat('HH:mm').format(dateTime);
  }

  static String formatDate(DateTime dateTime) {
    return DateFormat('dd/MM/yyyy').format(dateTime);
  }

  static String formatDateTime(DateTime dateTime) {
    return DateFormat('dd/MM/yyyy HH:mm').format(dateTime);
  }

  /// Format thông minh: "Hôm nay", "Hôm qua", hoặc ngày tháng
  static String formatSmartDate(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = DateTime(now.year, now.month, now.day - 1);
    final messageDate = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (messageDate == today) {
      return 'Hôm nay ${formatTime(dateTime)}';
    } else if (messageDate == yesterday) {
      return 'Hôm qua ${formatTime(dateTime)}';
    } else {
      return formatDateTime(dateTime);
    }
  }

  /// Format cho chat list: "14:30" hoặc "20/12"
  static String formatChatListTime(DateTime dateTime) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final messageDate = DateTime(dateTime.year, dateTime.month, dateTime.day);

    if (messageDate == today) {
      return formatTime(dateTime);
    } else {
      return DateFormat('dd/MM').format(dateTime);
    }
  }

  /// Tính khoảng thời gian từ bây giờ: "2 phút trước", "1 giờ trước"
  static String timeAgo(DateTime dateTime) {
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return 'Vừa xong';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes} phút trước';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} giờ trước';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} ngày trước';
    } else {
      return formatDate(dateTime);
    }
  }
}
