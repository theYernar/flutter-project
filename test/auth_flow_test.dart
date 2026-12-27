import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sartoria/src/feature/auth/bloc/auth_name_cubit.dart';
import 'package:sartoria/src/feature/auth/bloc/auth_otp_cubit.dart';
import 'package:sartoria/src/feature/auth/bloc/auth_phone_cubit.dart';
import 'package:sartoria/src/feature/auth/ui/pages/auth_name_page.dart';
import 'package:sartoria/src/feature/auth/ui/pages/auth_otp_page.dart';
import 'package:sartoria/src/feature/auth/ui/pages/login_page.dart';
import 'package:sartoria/src/feature/auth/ui/widgets/kz_phone_input_formatter.dart';

import 'helpers/fake_repositories.dart';

Widget _wrapWithApp(Widget child, {FakeAuthRepository? authRepo}) {
  return wrapWithTestApp(child, authRepository: authRepo);
}

void main() {
  group('KzPhoneInputFormatter', () {
    const formatter = KzPhoneInputFormatter();

    test('formats partial and full 10-digit numbers', () {
      final partial = formatter.formatEditUpdate(
        TextEditingValue.empty,
        const TextEditingValue(text: '70112', selection: TextSelection.collapsed(offset: 5)),
      );
      expect(partial.text, '701 12');

      final full = formatter.formatEditUpdate(
        TextEditingValue.empty,
        const TextEditingValue(text: '7011234567', selection: TextSelection.collapsed(offset: 10)),
      );
      expect(full.text, '701 123 45 67');
    });

    test('strips leading +7 or 8 on pasted 11-digit numbers', () {
      final pastedPlus7 = formatter.formatEditUpdate(
        TextEditingValue.empty,
        const TextEditingValue(
          text: '+7 701 123 45 67',
          selection: TextSelection.collapsed(offset: 16),
        ),
      );
      expect(pastedPlus7.text, '701 123 45 67');

      final pasted8 = formatter.formatEditUpdate(
        TextEditingValue.empty,
        const TextEditingValue(text: '87011234567', selection: TextSelection.collapsed(offset: 11)),
      );
      expect(pasted8.text, '701 123 45 67');
    });
  });

  group('Auth Cubits', () {
    test('AuthPhoneCubit validates 10 local digits and formats phone', () async {
      final cubit = AuthPhoneCubit();

      cubit.onDigitsChanged('701 12');
      expect(cubit.validateAndSubmit(), isFalse);
      expect(cubit.state.hasError, isTrue);

      cubit.onDigitsChanged('701 123 45 67');
      expect(cubit.state.hasError, isFalse);
      expect(cubit.validateAndSubmit(), isTrue);
      expect(cubit.state.formattedPhone, '+7 701 123 45 67');

      await cubit.close();
    });

    test('AuthOtpCubit validates code and supports resend countdown', () async {
      final cubit = AuthOtpCubit(initialSeconds: 0);

      expect(cubit.state.canResend, isTrue);
      expect(cubit.state.formattedCountdown, '00:00');

      cubit.onCodeChanged('4821');
      expect(cubit.validateAndSubmit(), isFalse);
      expect(cubit.state.hasError, isTrue);

      cubit.resendCode();
      expect(cubit.state.hasError, isFalse);
      expect(cubit.state.canResend, isFalse);
      expect(cubit.state.secondsRemaining, AuthOtpCubit.resendDurationSeconds);

      cubit.onCodeChanged('1234');
      expect(cubit.validateAndSubmit(), isTrue);
      expect(cubit.state.hasError, isFalse);

      await cubit.close();
    });

    test('AuthPhoneCubit validates password mode login and register', () async {
      final cubit = AuthPhoneCubit(initialSmsEnabled: false);

      expect(cubit.state.isSmsEnabled, isFalse);
      cubit.onDigitsChanged('7011234567');
      expect(await cubit.submitPasswordAuth(), isFalse);
      expect(cubit.state.showPasswordError, isTrue);

      cubit.onPasswordChanged('secret123');
      expect(await cubit.submitPasswordAuth(), isTrue);

      cubit.selectPasswordTab(AuthPasswordTab.register);
      expect(cubit.state.passwordTab, AuthPasswordTab.register);
      cubit.onPasswordChanged('short');
      expect(await cubit.submitPasswordAuth(), isFalse);
      expect(cubit.state.showPasswordError, isTrue);

      cubit.onPasswordChanged('secret123');
      cubit.onNameChanged('Алия');
      expect(await cubit.submitPasswordAuth(), isTrue);

      await cubit.close();
    });

    test('AuthNameCubit validates name and consent independently', () async {
      final cubit = AuthNameCubit();

      expect(cubit.validateAndSubmit(), isFalse);
      expect(cubit.state.showNameError, isTrue);
      expect(cubit.state.showConsentError, isTrue);

      cubit.onNameChanged('Алия');
      expect(cubit.state.showNameError, isFalse);
      expect(cubit.validateAndSubmit(), isFalse);
      expect(cubit.state.showNameError, isFalse);
      expect(cubit.state.showConsentError, isTrue);

      cubit.toggleConsent();
      expect(cubit.state.showConsentError, isFalse);
      expect(cubit.validateAndSubmit(), isTrue);

      await cubit.close();
    });
  });

  group('Auth Pages Layout', () {
    testWidgets('LoginPage shows SMS layout when sms auth enabled', (tester) async {
      final authRepo = FakeAuthRepository();
      addTearDown(authRepo.dispose);

      await tester.pumpWidget(_wrapWithApp(const LoginPage(), authRepo: authRepo));
      await tester.pumpAndSettle();

      expect(find.text('Вход или регистрация'), findsOneWidget);
      expect(find.text('Введите номер телефона, пришлём код в SMS.'), findsOneWidget);
      expect(find.text('Телефон'), findsOneWidget);
      expect(find.text('Продолжить'), findsOneWidget);
      expect(find.text('Введите номер полностью: +7 ··· ··· ·· ··'), findsNothing);

      await tester.enterText(find.byType(TextField), '70112');
      await tester.pump();
      await tester.tap(find.text('Продолжить'));
      await tester.pumpAndSettle();

      expect(find.text('701 12'), findsOneWidget);
      expect(find.text('Введите номер полностью: +7 ··· ··· ·· ··'), findsOneWidget);
    });

    testWidgets('LoginPage shows password login/register layout when sms auth disabled', (
      tester,
    ) async {
      final authRepo = FakeAuthRepository(smsAuthEnabled: false);
      addTearDown(authRepo.dispose);

      await tester.pumpWidget(_wrapWithApp(const LoginPage(), authRepo: authRepo));
      await tester.pumpAndSettle();

      expect(find.text('Вход'), findsOneWidget);
      expect(find.text('Регистрация'), findsOneWidget);
      expect(find.text('Пароль'), findsOneWidget);
      expect(find.text('Войти'), findsOneWidget);

      await tester.tap(find.text('Регистрация'));
      await tester.pumpAndSettle();
      expect(find.text('Имя'), findsOneWidget);
      expect(find.text('Создать аккаунт'), findsOneWidget);
    });

    testWidgets('AuthOtpPage shows countdown, invalid code error, and resend link', (tester) async {
      final authRepo = FakeAuthRepository();
      addTearDown(authRepo.dispose);

      await tester.pumpWidget(
        _wrapWithApp(const AuthOtpPage(phone: '+7 701 123 45 67'), authRepo: authRepo),
      );
      await tester.pump();

      expect(find.text('Код из SMS'), findsOneWidget);
      expect(find.text('Отправили на +7 701 123 45 67'), findsOneWidget);
      expect(find.text('Подтвердить'), findsOneWidget);
      expect(find.text('Отправить код ещё раз через 00:45'), findsOneWidget);

      await tester.enterText(find.byType(EditableText), '4821');
      await tester.pump();
      await tester.tap(find.text('Подтвердить'));
      await tester.pump();

      expect(find.text('Код не подошёл. Проверьте SMS или запросите новый'), findsOneWidget);

      await tester.pump(const Duration(seconds: 46));
      expect(find.text('Отправить код ещё раз'), findsOneWidget);

      await tester.tap(find.text('Отправить код ещё раз'));
      await tester.pump();
      expect(find.text('Отправить код ещё раз через 00:45'), findsOneWidget);
      expect(find.text('Код не подошёл. Проверьте SMS или запросите новый'), findsNothing);

      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('AuthNamePage shows default layout and validation errors', (tester) async {
      final authRepo = FakeAuthRepository();
      addTearDown(authRepo.dispose);

      await tester.pumpWidget(
        _wrapWithApp(const AuthNamePage(phone: '+7 701 123 45 67'), authRepo: authRepo),
      );
      await tester.pumpAndSettle();

      expect(find.text('Как вас зовут?'), findsOneWidget);
      expect(
        find.text('Этого номера у нас ещё нет. Осталось имя, и аккаунт готов.'),
        findsOneWidget,
      );
      expect(find.text('Имя'), findsOneWidget);
      expect(find.text('Создать аккаунт'), findsOneWidget);
      expect(find.text('Введите имя'), findsNothing);

      await tester.tap(find.text('Создать аккаунт'));
      await tester.pumpAndSettle();

      expect(find.text('Введите имя'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Айгерим');
      await tester.pump();
      expect(find.text('Введите имя'), findsNothing);
    });
  });
}
