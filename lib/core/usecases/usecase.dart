import 'package:dartz/dartz.dart';
import '../error/failures.dart';

/// Base UseCase Interface cho tất cả UseCases trong app
///
/// Clean Architecture quy định:
/// - UseCase chứa business logic thuần túy
/// - Mỗi UseCase làm MỘT việc duy nhất (Single Responsibility)
/// - UseCase không phụ thuộc vào framework (Flutter-independent)
///
/// Generic Types:
/// - [Type]: Kiểu dữ liệu trả về khi thành công
/// - [Params]: Tham số đầu vào của UseCase
///
/// Either Pattern (từ dartz):
/// - Left: Failure (lỗi)
/// - Right: Success (thành công)

abstract class UseCase<Type, Params> {
  /// Method call để thực thi UseCase
  ///
  /// Returns:
  /// - `Either<Failure, Type>`
  ///   - `Left(Failure)`: Khi có lỗi
  ///   - `Right(Type)`: Khi thành công
  Future<Either<Failure, Type>> call(Params params);
}

/// NoParams class - Dùng khi UseCase không cần tham số
class NoParams {
  const NoParams();
}
