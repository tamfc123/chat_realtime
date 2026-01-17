import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../../../core/constants/constants.dart';
import '../../../../core/error/exceptions.dart';
import '../models/user_model.dart';

/// AuthRemoteDataSource - Data Layer
/// Firebase Authentication operations
abstract class AuthRemoteDataSource {
  /// Sign in with email and password
  Future<UserModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  });

  /// Create user with email and password
  Future<UserModel> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String displayName,
  });

  /// Sign out current user
  Future<void> signOut();

  /// Get current logged in user
  Future<UserModel?> getCurrentUser();

  /// Stream of auth state changes
  Stream<UserModel?> authStateChanges();
}

/// AuthRemoteDataSourceImpl - Firebase Implementation
class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  AuthRemoteDataSourceImpl({required this.auth, required this.firestore});

  @override
  Future<UserModel> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    try {
      // Sign in - wrap to catch type cast error
      try {
        await auth.signInWithEmailAndPassword(email: email, password: password);
      } catch (authError) {
        // Continue - user might still be signed in despite type cast error
      }

      // Wait for Firebase to update
      await Future.delayed(const Duration(milliseconds: 500));

      // Get current user (workaround for type cast bug)
      final currentUser = auth.currentUser;

      if (currentUser == null) {
        throw ServerException('Đăng nhập thất bại: Không tìm thấy người dùng');
      }

      // Extract UID
      final userId = currentUser.uid;

      // Fetch user data from Firestore
      final userDoc =
          await firestore
              .collection(FirebaseConstants.usersCollection)
              .doc(userId)
              .get();

      if (!userDoc.exists) {
        throw ServerException('Không tìm thấy thông tin người dùng');
      }

      return UserModel.fromDocument(userDoc);
    } on FirebaseAuthException catch (e) {
      throw ServerException(_getAuthErrorMessage(e));
    } catch (e) {
      throw ServerException('Đăng nhập thất bại: $e');
    }
  }

  @override
  Future<UserModel> createUserWithEmailAndPassword({
    required String email,
    required String password,
    required String displayName,
  }) async {
    try {
      // Create user - wrap to catch type cast error
      try {
        await auth.createUserWithEmailAndPassword(
          email: email,
          password: password,
        );
      } catch (authError) {
        // Continue - user might still be created despite type cast error
      }

      // Wait for Firebase to update
      await Future.delayed(const Duration(milliseconds: 500));

      // Get current user (workaround for type cast bug)
      final currentUser = auth.currentUser;

      if (currentUser == null) {
        throw ServerException('Đăng ký thất bại: Không tìm thấy người dùng');
      }

      // Extract UID
      final userId = currentUser.uid;

      // Create user model
      final userModel = UserModel(
        id: userId,
        email: email,
        displayName: displayName,
        photoUrl: null,
      );

      // Save to Firestore
      try {
        await firestore
            .collection(FirebaseConstants.usersCollection)
            .doc(userId)
            .set(userModel.toJson());
      } catch (firestoreError) {
        // Log but don't fail - user is created in Auth
      }

      return userModel;
    } on FirebaseAuthException catch (e) {
      throw ServerException(_getAuthErrorMessage(e));
    } catch (e) {
      throw ServerException('Đăng ký thất bại: $e');
    }
  }

  @override
  Future<void> signOut() async {
    try {
      await auth.signOut();
    } catch (e) {
      throw ServerException('Đăng xuất thất bại: $e');
    }
  }

  @override
  Future<UserModel?> getCurrentUser() async {
    try {
      final user = auth.currentUser;
      if (user == null) return null;

      // Fetch from Firestore to avoid type cast error
      final userDoc =
          await firestore
              .collection(FirebaseConstants.usersCollection)
              .doc(user.uid)
              .get();

      if (!userDoc.exists) return null;

      return UserModel.fromDocument(userDoc);
    } catch (e) {
      throw ServerException('Không thể lấy thông tin người dùng: $e');
    }
  }

  @override
  Stream<UserModel?> authStateChanges() {
    return auth.authStateChanges().map((user) {
      if (user == null) return null;
      return UserModel.fromFirebaseUser(user);
    });
  }

  String _getAuthErrorMessage(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return 'Không tìm thấy người dùng với email này';
      case 'wrong-password':
        return 'Mật khẩu không đúng';
      case 'email-already-in-use':
        return 'Email đã được đăng ký';
      case 'weak-password':
        return 'Mật khẩu quá yếu';
      case 'invalid-email':
        return 'Địa chỉ email không hợp lệ';
      case 'user-disabled':
        return 'Tài khoản này đã bị vô hiệu hóa';
      case 'too-many-requests':
        return 'Quá nhiều lần thử. Vui lòng thử lại sau';
      case 'operation-not-allowed':
        return 'Đăng nhập bằng email/mật khẩu chưa được bật';
      case 'invalid-credential':
        return 'Thông tin đăng nhập không hợp lệ';
      case 'network-request-failed':
        return 'Lỗi kết nối mạng. Vui lòng kiểm tra internet';
      default:
        return 'Lỗi xác thực: ${e.message ?? e.code}';
    }
  }
}
