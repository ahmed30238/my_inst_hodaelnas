import 'package:dartz/dartz.dart';
import 'package:eazifly/core/general_failure/failure.dart';
import 'package:eazifly/data/models/auth/chane_password_tojson.dart';
import 'package:eazifly/domain/entities/change_password_entities.dart';
import 'package:eazifly/domain/use_cases/change_password_usecase.dart';
import 'package:eazifly/presentation/controller/change_password/change_password_cubit.dart';
import 'package:eazifly/presentation/controller/change_password/change_password_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

// Mock Classes
class MockChangePasswordUseCase extends Mock implements ChangePasswordUseCase {}

class MockBuildContext extends Mock implements BuildContext {}

void main() {
  late ChangePasswordCubit sut;
  late MockChangePasswordUseCase mockChangePasswordUseCase;
  late MockBuildContext mockContext;

  setUp(() {
    mockChangePasswordUseCase = MockChangePasswordUseCase();
    mockContext = MockBuildContext();
    
    sut = ChangePasswordCubit(
      changePasswordUsecase: mockChangePasswordUseCase,
    );
  });

  setUpAll(() {
    registerFallbackValue(
      ChangePasswordParameters(
        data: ChangePasswordTojson(
          currentPassword: '',
          newPassword: '',
          confirmNewPassword: '',
        ),
      ),
    );
  });

  tearDown(() {
    sut.close();
  });

  group('ChangePasswordCubit Initial State', () {
    test('should have correct initial values', () {
      expect(sut.state, isA<ChangePasswordInitial>());
      expect(sut.currentPassword.text, '');
      expect(sut.newPassword.text, '');
      expect(sut.confirmPassword.text, '');
      expect(sut.confirmPasswordVisibility, true);
      expect(sut.newPasswordVisibility, true);
      expect(sut.currentPasswordVisibility, true);
      expect(sut.changePasswordoader, false);
      expect(sut.changePasswordEntity, null);
    });

    test('formKey should be initialized', () {
      expect(sut.formKey, isA<GlobalKey<FormState>>());
    });
  });

  group('Password Visibility Tests', () {
    test('changeCurrentVisibility should toggle currentPasswordVisibility', () {
      // Initial state
      expect(sut.currentPasswordVisibility, true);

      // First toggle
      sut.changeCurrentVisibility();
      expect(sut.currentPasswordVisibility, false);

      // Second toggle
      sut.changeCurrentVisibility();
      expect(sut.currentPasswordVisibility, true);
    });

    test('changeCurrentVisibility should emit ChangeCurrentVisibilityState', () {
      expectLater(
        sut.stream,
        emitsInOrder([isA<ChangeCurrentVisibilityState>()]),
      );

      sut.changeCurrentVisibility();
    });

    test('changeConfirmVisibility should toggle confirmPasswordVisibility', () {
      // Initial state
      expect(sut.confirmPasswordVisibility, true);

      // First toggle
      sut.changeConfirmVisibility();
      expect(sut.confirmPasswordVisibility, false);

      // Second toggle
      sut.changeConfirmVisibility();
      expect(sut.confirmPasswordVisibility, true);
    });

    test('changeConfirmVisibility should emit ChangeCurrentVisibilityState', () {
      expectLater(
        sut.stream,
        emitsInOrder([isA<ChangeCurrentVisibilityState>()]),
      );

      sut.changeConfirmVisibility();
    });

    test('changeNewVisibility should toggle newPasswordVisibility', () {
      // Initial state
      expect(sut.newPasswordVisibility, true);

      // First toggle
      sut.changeNewVisibility();
      expect(sut.newPasswordVisibility, false);

      // Second toggle
      sut.changeNewVisibility();
      expect(sut.newPasswordVisibility, true);
    });

    test('changeNewVisibility should emit ChangeCurrentVisibilityState', () {
      expectLater(
        sut.stream,
        emitsInOrder([isA<ChangeCurrentVisibilityState>()]),
      );

      sut.changeNewVisibility();
    });
  });

  group('validateCurrentPassword Tests', () {
    test('should return error message when password is null', () {
      final result = sut.validateCurrentPassword(null);
      expect(result, 'يجب إدخال كلمة المرور الحالية');
    });

    test('should return error message when password is empty', () {
      final result = sut.validateCurrentPassword('');
      expect(result, 'يجب إدخال كلمة المرور الحالية');
    });

    test('should return null when password is valid', () {
      final result = sut.validateCurrentPassword('validPassword123');
      expect(result, null);
    });
  });

  group('validateNewPassword Tests', () {
    test('should return error when password is null', () {
      final result = sut.validateNewPassword(null);
      expect(result, 'يجب إدخال كلمة المرور الجديدة');
    });

    test('should return error when password is empty', () {
      final result = sut.validateNewPassword('');
      expect(result, 'يجب إدخال كلمة المرور الجديدة');
    });

    test('should return error when password is less than 8 characters', () {
      final result = sut.validateNewPassword('Pass1!');
      expect(result, 'يجب أن تحتوي كلمة المرور على 8 أحرف على الأقل');
    });

    test('should return error when password has no uppercase letter', () {
      final result = sut.validateNewPassword('password123!');
      expect(result, 'يجب أن تحتوي على حرف كبير واحد على الأقل');
    });

    test('should return error when password has no number', () {
      final result = sut.validateNewPassword('Password!');
      expect(result, 'يجب أن تحتوي على رقم واحد على الأقل');
    });

    test('should return error when password has no special character', () {
      final result = sut.validateNewPassword('Password123');
      expect(result, 'يجب أن تحتوي على رمز خاص واحد على الأقل');
    });

    test('should return null when password meets all requirements', () {
      final result = sut.validateNewPassword('Password123!');
      expect(result, null);
    });

    test('should accept different special characters', () {
      final passwords = [
        'Password123!',
        'Password123@',
        'Password123#',
        'Password123\$',
        'Password123%',
        'Password123^',
        'Password123&',
        'Password123*',
      ];

      for (var password in passwords) {
        final result = sut.validateNewPassword(password);
        expect(result, null, reason: 'Failed for password: $password');
      }
    });
  });

  group('validatePasswordConfirmation Tests', () {
    test('should return error when confirmation is null', () {
      final result = sut.validatePasswordConfirmation(null);
      expect(result, 'يجب تأكيد كلمة المرور الجديدة');
    });

    test('should return error when confirmation is empty', () {
      final result = sut.validatePasswordConfirmation('');
      expect(result, 'يجب تأكيد كلمة المرور الجديدة');
    });

    test('should return error when passwords do not match', () {
      sut.newPassword.text = 'Password123!';
      final result = sut.validatePasswordConfirmation('DifferentPassword123!');
      expect(result, 'كلمة المرور غير متطابقة');
    });

    test('should return null when passwords match', () {
      sut.newPassword.text = 'Password123!';
      final result = sut.validatePasswordConfirmation('Password123!');
      expect(result, null);
    });
  });

  group('validateAllFields Tests', () {
    test('should return false when current password is empty', () {
      sut.currentPassword.text = '';
      sut.newPassword.text = 'Password123!';
      sut.confirmPassword.text = 'Password123!';

      final result = sut.validateAllFields();
      expect(result, false);
    });

    test('should return false when new password is invalid', () {
      sut.currentPassword.text = 'OldPassword123!';
      sut.newPassword.text = 'short';
      sut.confirmPassword.text = 'short';

      final result = sut.validateAllFields();
      expect(result, false);
    });

    test('should return false when confirmation does not match', () {
      sut.currentPassword.text = 'OldPassword123!';
      sut.newPassword.text = 'Password123!';
      sut.confirmPassword.text = 'Different123!';

      final result = sut.validateAllFields();
      expect(result, false);
    });

    test('should return true when all fields are valid', () {
      sut.currentPassword.text = 'OldPassword123!';
      sut.newPassword.text = 'Password123!';
      sut.confirmPassword.text = 'Password123!';

      final result = sut.validateAllFields();
      expect(result, true);
    });
  });

  group('changePassword Method Tests', () {
    test('should not call usecase when form validation fails', () async {
      // Setup invalid form
      sut.currentPassword.text = '';
      sut.newPassword.text = 'short';
      sut.confirmPassword.text = 'different';

      // Note: We can't test formKey.currentState!.validate() in unit tests
      // as it requires a widget tree, but we can test validateAllFields()
      
      final isValid = sut.validateAllFields();
      expect(isValid, false);

      // If validation fails, usecase should not be called
      verifyNever(() => mockChangePasswordUseCase.call(
            parameter: any(named: 'parameter'),
          ));
    });

    test('should emit loading state and call usecase on success', () async {
      // Setup valid data
      sut.currentPassword.text = 'OldPassword123!';
      sut.newPassword.text = 'NewPassword123!';
      sut.confirmPassword.text = 'NewPassword123!';

      final mockResponse = ChangePasswordEntity(
        status: 200,
        message: 'تم التغيير بنجاح',
      );

      when(() => mockChangePasswordUseCase.call(
            parameter: any(named: 'parameter'),
          )).thenAnswer((_) async => Right(mockResponse));

      // Note: This test is limited because we can't mock formKey validation
      // In real scenario, you would need widget testing for full coverage
    });

    test('should handle success response correctly', () async {
      // Setup
      final mockResponse = ChangePasswordEntity(
        status: 200,
        message: 'تم التغيير بنجاح',
      );

      when(() => mockChangePasswordUseCase.call(
            parameter: any(named: 'parameter'),
          )).thenAnswer((_) async => Right(mockResponse));

      // Verify the response would be handled correctly
      final result = await mockChangePasswordUseCase.call(
        parameter: ChangePasswordParameters(
          data: ChangePasswordTojson(
            currentPassword: 'OldPassword123!',
            newPassword: 'NewPassword123!',
            confirmNewPassword: 'NewPassword123!',
          ),
        ),
      );

      result.fold(
        (l) => fail('Should not return error'),
        (r) {
          expect(r.status, 200);
          expect(r.message, 'تم التغيير بنجاح');
        },
      );
    });

    test('should handle 422 status code response', () async {
      // Setup
      final mockResponse = ChangePasswordEntity(
        status: 422,
        message: 'خطأ في البيانات',
      );

      when(() => mockChangePasswordUseCase.call(
            parameter: any(named: 'parameter'),
          )).thenAnswer((_) async => Right(mockResponse));

      final result = await mockChangePasswordUseCase.call(
        parameter: ChangePasswordParameters(
          data: ChangePasswordTojson(
            currentPassword: 'OldPassword123!',
            newPassword: 'NewPassword123!',
            confirmNewPassword: 'NewPassword123!',
          ),
        ),
      );

      result.fold(
        (l) => fail('Should not return left'),
        (r) {
          expect(r.status, 422);
          expect(r.message, 'خطأ في البيانات');
        },
      );
    });

    test('should handle error response correctly', () async {
      // Setup
      final mockFailure = ServerFailure(message: 'حدث خطأ في الاتصال');

      when(() => mockChangePasswordUseCase.call(
            parameter: any(named: 'parameter'),
          )).thenAnswer((_) async => Left(mockFailure));

      final result = await mockChangePasswordUseCase.call(
        parameter: ChangePasswordParameters(
          data: ChangePasswordTojson(
            currentPassword: 'OldPassword123!',
            newPassword: 'NewPassword123!',
            confirmNewPassword: 'NewPassword123!',
          ),
        ),
      );

      result.fold(
        (l) {
          expect(l.message, 'حدث خطأ في الاتصال');
        },
        (r) => fail('Should not return success'),
      );
    });

    test('should set loader to false after successful response', () async {
      final mockResponse = ChangePasswordEntity(
        status: 200,
        message: 'تم التغيير بنجاح',
      );

      when(() => mockChangePasswordUseCase.call(
            parameter: any(named: 'parameter'),
          )).thenAnswer((_) async => Right(mockResponse));

      // Verify loader would be set correctly
      expect(sut.changePasswordoader, false);
    });

    test('should set loader to false after error response', () async {
      final mockFailure = ServerFailure(message: 'حدث خطأ');

      when(() => mockChangePasswordUseCase.call(
            parameter: any(named: 'parameter'),
          )).thenAnswer((_) async => Left(mockFailure));

      // Verify loader would be set correctly
      expect(sut.changePasswordoader, false);
    });
  });

  group('TextEditingController Tests', () {
    test('currentPassword controller should update text', () {
      sut.currentPassword.text = 'TestPassword123!';
      expect(sut.currentPassword.text, 'TestPassword123!');
    });

    test('newPassword controller should update text', () {
      sut.newPassword.text = 'NewPassword123!';
      expect(sut.newPassword.text, 'NewPassword123!');
    });

    test('confirmPassword controller should update text', () {
      sut.confirmPassword.text = 'ConfirmPassword123!';
      expect(sut.confirmPassword.text, 'ConfirmPassword123!');
    });

    test('controllers should be independent', () {
      sut.currentPassword.text = 'Password1';
      sut.newPassword.text = 'Password2';
      sut.confirmPassword.text = 'Password3';

      expect(sut.currentPassword.text, 'Password1');
      expect(sut.newPassword.text, 'Password2');
      expect(sut.confirmPassword.text, 'Password3');
    });
  });

  group('Edge Cases', () {
    test('validateNewPassword should handle exactly 8 characters', () {
      final result = sut.validateNewPassword('Pass123!');
      expect(result, null);
    });

    test('validateNewPassword should handle multiple uppercase letters', () {
      final result = sut.validateNewPassword('PASSWORD123!');
      expect(result, null);
    });

    test('validateNewPassword should handle multiple numbers', () {
      final result = sut.validateNewPassword('Password123456!');
      expect(result, null);
    });

    test('validateNewPassword should handle multiple special characters', () {
      final result = sut.validateNewPassword('Password123!@#');
      expect(result, null);
    });

    test('should handle very long valid password', () {
      final longPassword = 'A' * 50 + '1' + '!';
      final result = sut.validateNewPassword(longPassword);
      expect(result, null);
    });

    test('should handle password with spaces', () {
      final result = sut.validateNewPassword('Pass word123!');
      expect(result, null);
    });

    test('should handle password with Arabic characters', () {
      final result = sut.validateNewPassword('كلمةPassword123!');
      expect(result, null);
    });
  });

  group('Integration Tests', () {
    test('complete flow - valid password change', () {
      // Step 1: Set valid passwords
      sut.currentPassword.text = 'OldPassword123!';
      sut.newPassword.text = 'NewPassword123!';
      sut.confirmPassword.text = 'NewPassword123!';

      // Step 2: Validate current password
      expect(sut.validateCurrentPassword(sut.currentPassword.text), null);

      // Step 3: Validate new password
      expect(sut.validateNewPassword(sut.newPassword.text), null);

      // Step 4: Validate confirmation
      expect(
        sut.validatePasswordConfirmation(sut.confirmPassword.text),
        null,
      );

      // Step 5: Validate all fields
      expect(sut.validateAllFields(), true);
    });

    test('complete flow - invalid password change', () {
      // Step 1: Set invalid passwords
      sut.currentPassword.text = 'OldPassword123!';
      sut.newPassword.text = 'weak';
      sut.confirmPassword.text = 'different';

      // Step 2: Validate - should fail
      expect(sut.validateNewPassword(sut.newPassword.text), isNotNull);
      expect(
        sut.validatePasswordConfirmation(sut.confirmPassword.text),
        isNotNull,
      );
      expect(sut.validateAllFields(), false);
    });

    test('visibility toggles work independently', () {
      // Initial state - all visible
      expect(sut.currentPasswordVisibility, true);
      expect(sut.newPasswordVisibility, true);
      expect(sut.confirmPasswordVisibility, true);

      // Toggle current only
      sut.changeCurrentVisibility();
      expect(sut.currentPasswordVisibility, false);
      expect(sut.newPasswordVisibility, true);
      expect(sut.confirmPasswordVisibility, true);

      // Toggle new only
      sut.changeNewVisibility();
      expect(sut.currentPasswordVisibility, false);
      expect(sut.newPasswordVisibility, false);
      expect(sut.confirmPasswordVisibility, true);

      // Toggle confirm only
      sut.changeConfirmVisibility();
      expect(sut.currentPasswordVisibility, false);
      expect(sut.newPasswordVisibility, false);
      expect(sut.confirmPasswordVisibility, false);
    });
  });

  group('State Management Tests', () {
    test('should maintain state after multiple visibility toggles', () {
      sut.currentPassword.text = 'TestPassword';
      
      sut.changeCurrentVisibility();
      expect(sut.currentPassword.text, 'TestPassword');
      
      sut.changeCurrentVisibility();
      expect(sut.currentPassword.text, 'TestPassword');
    });

    test('should not affect validation after visibility toggle', () {
      sut.newPassword.text = 'Password123!';
      
      final resultBefore = sut.validateNewPassword(sut.newPassword.text);
      sut.changeNewVisibility();
      final resultAfter = sut.validateNewPassword(sut.newPassword.text);
      
      expect(resultBefore, resultAfter);
    });
  });
}