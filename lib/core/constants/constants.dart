/// Tổ chức theo nhóm:
/// - FirebaseConstants: Firebase collection names, field names
/// - AppConstants: App settings, configurations
/// - UIConstants: UI-related constants (padding, sizes, etc.)
library;

// ==================== FIREBASE CONSTANTS ====================

/// Firebase Constants - Tên collections và fields trong Firestore
class FirebaseConstants {
  // Private constructor để prevent instantiation
  FirebaseConstants._();

  // ========== COLLECTION NAMES ==========

  /// Collection: users
  /// Lưu thông tin người dùng
  static const String usersCollection = 'users';

  /// Collection: chats
  /// Lưu thông tin phòng chat (1-1 hoặc group)
  static const String chatsCollection = 'chats';

  /// Collection: messages
  /// Lưu tin nhắn trong các phòng chat
  static const String messagesCollection = 'messages';

  // ========== USER FIELDS ==========

  /// Field: userId
  static const String userIdField = 'userId';

  /// Field: email
  static const String emailField = 'email';

  /// Field: displayName
  static const String displayNameField = 'displayName';

  /// Field: photoUrl
  static const String photoUrlField = 'photoUrl';

  /// Field: createdAt
  static const String createdAtField = 'createdAt';

  /// Field: lastSeen
  static const String lastSeenField = 'lastSeen';

  /// Field: isOnline
  static const String isOnlineField = 'isOnline';

  // ========== CHAT FIELDS ==========

  /// Field: chatId
  static const String chatIdField = 'chatId';

  /// Field: participants (array of user IDs)
  static const String participantsField = 'participants';

  /// Field: lastMessage
  static const String lastMessageField = 'lastMessage';

  /// Field: lastMessageTime
  static const String lastMessageTimeField = 'lastMessageTime';

  /// Field: chatType (1-1 or group)
  static const String chatTypeField = 'chatType';

  /// Field: chatName (for group chats)
  static const String chatNameField = 'chatName';

  // ========== MESSAGE FIELDS ==========

  /// Field: messageId
  static const String messageIdField = 'messageId';

  /// Field: senderId
  static const String senderIdField = 'senderId';

  /// Field: senderName
  static const String senderNameField = 'senderName';

  /// Field: content
  static const String contentField = 'content';

  /// Field: timestamp
  static const String timestampField = 'timestamp';

  /// Field: isRead
  static const String isReadField = 'isRead';

  /// Field: imageUrl
  static const String imageUrlField = 'imageUrl';

  /// Field: messageType (text, image, file)
  static const String messageTypeField = 'messageType';

  // ========== CHAT TYPES ==========

  /// Chat type: one-to-one
  static const String chatTypeOneToOne = 'one-to-one';

  /// Chat type: group
  static const String chatTypeGroup = 'group';

  // ========== MESSAGE TYPES ==========

  /// Message type: text
  static const String messageTypeText = 'text';

  /// Message type: image
  static const String messageTypeImage = 'image';

  /// Message type: file
  static const String messageTypeFile = 'file';
}

// ==================== APP CONSTANTS ====================

/// App Constants - Cấu hình chung của app
class AppConstants {
  // Private constructor để prevent instantiation
  AppConstants._();

  // ========== APP INFO ==========

  /// Tên app
  static const String appName = 'Chat Realtime';

  /// Version
  static const String appVersion = '1.0.0';

  // ========== PAGINATION ==========

  /// Số lượng tin nhắn load mỗi lần
  static const int messagePageSize = 50;

  /// Số lượng chat load mỗi lần trong chat list
  static const int chatListPageSize = 20;

  // ========== CACHE ==========

  /// Tên Hive box cho messages
  static const String messageBoxName = 'messages';

  /// Tên Hive box cho chats
  static const String chatBoxName = 'chats';

  /// Tên Hive box cho user data
  static const String userBoxName = 'users';

  // ========== TIMEOUTS ==========

  /// Timeout cho network requests (seconds)
  static const int networkTimeout = 30;

  /// Timeout cho Firebase operations (seconds)
  static const int firebaseTimeout = 15;

  // ========== FILE UPLOAD ==========

  /// Max file size cho upload (bytes) - 10MB
  static const int maxFileSize = 10 * 1024 * 1024;

  /// Max image size (bytes) - 5MB
  static const int maxImageSize = 5 * 1024 * 1024;

  /// Allowed image extensions
  static const List<String> allowedImageExtensions = [
    'jpg',
    'jpeg',
    'png',
    'gif',
  ];

  /// Allowed file extensions
  static const List<String> allowedFileExtensions = [
    'pdf',
    'doc',
    'docx',
    'txt',
  ];
}

// ==================== UI CONSTANTS ====================

/// UI Constants - Các hằng số liên quan đến UI
class UIConstants {
  // Private constructor để prevent instantiation
  UIConstants._();

  // ========== SPACING ==========

  /// Padding nhỏ
  static const double paddingSmall = 8.0;

  /// Padding medium
  static const double paddingMedium = 16.0;

  /// Padding lớn
  static const double paddingLarge = 24.0;

  // ========== BORDER RADIUS ==========

  /// Border radius cho message bubble
  static const double messageBubbleRadius = 20.0;

  /// Border radius cho card
  static const double cardRadius = 12.0;

  /// Border radius cho input field
  static const double inputFieldRadius = 24.0;

  // ========== SIZES ==========

  /// Avatar size nhỏ
  static const double avatarSizeSmall = 32.0;

  /// Avatar size medium
  static const double avatarSizeMedium = 48.0;

  /// Avatar size lớn
  static const double avatarSizeLarge = 80.0;

  /// Icon size
  static const double iconSize = 24.0;

  // ========== ANIMATION DURATIONS ==========

  /// Duration cho animation ngắn (milliseconds)
  static const int animationDurationShort = 200;

  /// Duration cho animation medium (milliseconds)
  static const int animationDurationMedium = 300;

  /// Duration cho animation dài (milliseconds)
  static const int animationDurationLong = 500;
}
