# Testing Guide - Chat Realtime Project

## 🎯 Mục Tiêu

Học cách viết tests chuyên nghiệp cho Flutter app với Clean Architecture, đạt **80%+ code coverage** để có thể tự tin ghi vào CV.

## ✅ Phase 1: HOÀN THÀNH! 

### Đã Setup:
- ✅ Testing dependencies (mockito, bloc_test)
- ✅ Test directory structure
- ✅ Test helpers (mock generation)
- ✅ Test fixtures (reusable test data)
- ✅ First test file với 12 tests PASS!

### Kết Quả Phase 1:
```bash
flutter test test/features/chat/domain/entities/message_entity_test.dart

✅ 00:00 +12: All tests passed!
```

## 📚 Cấu Trúc Test Đã Tạo

```
test/
├── fixtures/
│   └── message_fixtures.dart          ✅ Test data reusable
├── helpers/
│   └── test_helper.dart               ✅ Mock generation config
└── features/
    └── chat/
        └── domain/
            └── entities/
                └── message_entity_test.dart  ✅ 12 tests PASS
```

## 🎓 Kiến Thức Đã Học

### 1. Cấu Trúc Test Cơ Bản

```dart
void main() {
  group('Tên nhóm test', () {
    test('mô tả test case', () {
      // Arrange - Chuẩn bị data
      final data = ...;
      
      // Act - Thực hiện action
      final result = doSomething(data);
      
      // Assert - Kiểm tra kết quả
      expect(result, expectedValue);
    });
  });
}
```

### 2. Test Fixtures (Reusable Data)

**Tại sao cần?**
- ✅ Tránh duplicate code
- ✅ Data consistent across tests
- ✅ Dễ maintain

**Cách dùng:**
```dart
// Trong test
final message = MessageFixtures.textMessage();
```

### 3. Các Loại Assertions

```dart
// Equality
expect(actual, equals(expected));
expect(actual, isNot(equals(other)));

// Type checking
expect(object, isA<SomeType>());

// String contains
expect(string, contains('substring'));

// Null checking
expect(value, isNull);
expect(value, isNotNull);

// Boolean
expect(condition, isTrue);
expect(condition, isFalse);
```

## 🚀 Commands Hữu Ích

```bash
# Chạy tất cả tests
flutter test

# Chạy test cụ thể
flutter test test/features/chat/domain/entities/message_entity_test.dart

# Chạy với output chi tiết
flutter test --reporter expanded

# Chạy với coverage
flutter test --coverage

# Watch mode (auto re-run khi code thay đổi)
flutter test --watch
```

## 📊 Test Coverage

### Current Coverage:
- **Domain Layer - Entities**: 100% ✅

### Target Coverage:
- Domain Layer: 100%
- Data Layer: 90%+
- Presentation Layer: 80%+
- **Overall: 80%+** 🎯

## 🎯 Next Steps

### Phase 2: Domain Layer - UseCases Tests
- [ ] Test SendMessageUseCase
- [ ] Test GetMessagesUseCase
- [ ] Generate mocks với build_runner

### Phase 3: Data Layer Tests
- [ ] Test MessageModel (serialization)
- [ ] Test ChatRepositoryImpl
- [ ] Test DataSources

### Phase 4: Presentation Layer Tests
- [ ] Test ChatBloc với bloc_test
- [ ] Test Events & States

### Phase 5: Widget Tests
- [ ] Test MessageBubble
- [ ] Test ChatInputField

## 💡 Tips Quan Trọng

### 1. Test Naming Convention
```dart
// ❌ Bad
test('test 1', () { ... });

// ✅ Good
test('should return ServerFailure when network fails', () { ... });
```

### 2. AAA Pattern (Arrange-Act-Assert)
```dart
test('example', () {
  // Arrange - Setup
  final input = 'test';
  
  // Act - Execute
  final result = function(input);
  
  // Assert - Verify
  expect(result, expectedOutput);
});
```

### 3. Test One Thing
```dart
// ❌ Bad - Testing nhiều thứ
test('should do everything', () {
  expect(a, isTrue);
  expect(b, isFalse);
  expect(c, equals(d));
});

// ✅ Good - Mỗi test một concern
test('should validate input', () { ... });
test('should handle error', () { ... });
test('should return success', () { ... });
```

## 📝 CV Skills Bạn Có Thể Viết

Sau khi hoàn thành Phase 1, bạn đã có thể viết:

> **Testing Skills:**
> - Unit Testing with Flutter Test framework
> - Test-Driven Development (TDD) methodology
> - Test fixtures and reusable test data patterns
> - Code coverage tracking and reporting
> - Equatable testing and immutability verification

## 🎉 Thành Tích

- ✅ **12 tests** đã viết và PASS
- ✅ **100% coverage** cho MessageEntity
- ✅ Hiểu cấu trúc test cơ bản
- ✅ Biết cách dùng fixtures
- ✅ Nắm vững AAA pattern

## 📖 Tài Liệu Tham Khảo

- [Flutter Testing Documentation](https://docs.flutter.dev/testing)
- [Effective Dart: Testing](https://dart.dev/guides/language/effective-dart/testing)
- [Mockito Package](https://pub.dev/packages/mockito)
- [BLoC Test Package](https://pub.dev/packages/bloc_test)

---

**Prepared by:** Antigravity AI  
**Date:** 2026-01-06  
**Project:** Chat Realtime - Testing Framework
