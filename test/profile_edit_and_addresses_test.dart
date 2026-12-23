import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sartoria/src/core/constant/localization/localization.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/feature/profile/bloc/profile_addresses_cubit.dart';
import 'package:sartoria/src/feature/profile/bloc/profile_edit_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/pages/profile_addresses_page.dart';
import 'package:sartoria/src/feature/profile/ui/pages/profile_change_phone_otp_page.dart';
import 'package:sartoria/src/feature/profile/ui/pages/profile_change_phone_page.dart';
import 'package:sartoria/src/feature/profile/ui/pages/profile_edit_page.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/dd_mm_yyyy_input_formatter.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    locale: const Locale('ru'),
    theme: AppTheme.light,
    localizationsDelegates: Localization.localizationDelegates,
    supportedLocales: Localization.supportedLocales,
    home: child,
  );
}

void main() {
  group('DdMmYyyyInputFormatter', () {
    const formatter = DdMmYyyyInputFormatter();

    test('formats digits into DD.MM.YYYY', () {
      final result = formatter.formatEditUpdate(
        TextEditingValue.empty,
        const TextEditingValue(text: '14051996', selection: TextSelection.collapsed(offset: 8)),
      );
      expect(result.text, '14.05.1996');
    });
  });

  group('ProfileEditCubit & ProfileAddressesCubit', () {
    test('ProfileEditCubit validates first name, email, and shows saved banner', () async {
      final cubit = ProfileEditCubit(email: 'name@mail');

      expect(cubit.validateAndSave(), isFalse);
      expect(cubit.state.showFirstNameError, isTrue);
      expect(cubit.state.showEmailError, isTrue);
      expect(cubit.state.showSavedBanner, isFalse);

      cubit.onFirstNameChanged('Айгерим');
      cubit.onEmailChanged('name@mail.kz');
      expect(cubit.validateAndSave(), isTrue);
      expect(cubit.state.showFirstNameError, isFalse);
      expect(cubit.state.showEmailError, isFalse);
      expect(cubit.state.showSavedBanner, isTrue);

      await cubit.close();
    });

    test('ProfileAddressesCubit adds and removes addresses', () async {
      final cubit = ProfileAddressesCubit();

      cubit.addAddress({'id': 'a1', 'formatted': 'Алматы, пр. Достык, 97'});
      expect(cubit.state.addresses, hasLength(1));

      cubit.removeAddress('a1');
      expect(cubit.state.addresses, isEmpty);

      await cubit.close();
    });
  });

  group('Edit Profile, Change Phone & Addresses Pages Layout', () {
    testWidgets('ProfileEditPage renders fields, validation errors, and saved banner', (
      tester,
    ) async {
      await tester.pumpWidget(
        _wrap(
          const ProfileEditPage(
            initialLastName: 'Нурланова',
            initialPhone: '+7 701 123 45 67',
            initialEmail: 'name@mail',
          ),
        ),
      );
      await tester.pump();

      expect(find.text('МОИ ДАННЫЕ'), findsOneWidget);
      expect(find.text('Сменить'), findsOneWidget);
      expect(find.text('По этому номеру вы входите'), findsOneWidget);
      expect(find.text('Поздравим бонусами'), findsOneWidget);

      await tester.tap(find.text('Сохранить'));
      await tester.pump();

      expect(find.text('Введите имя'), findsOneWidget);
      expect(find.text('Введите e-mail полностью, например name@mail.kz'), findsOneWidget);

      final textFields = find.byType(TextField);
      await tester.enterText(textFields.at(0), 'Айгерим');
      await tester.enterText(textFields.at(2), 'name@mail.kz');
      await tester.enterText(textFields.at(3), '14051996');
      await tester.pump();

      await tester.tap(find.text('Сохранить'));
      await tester.pump();

      expect(find.text('14.05.1996'), findsOneWidget);
      expect(find.text('Поздравим бонусами'), findsNothing);
      expect(find.text('Данные сохранены'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('ProfileChangePhonePage and ProfileChangePhoneOtpPage render change-phone flow', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(const ProfileChangePhonePage()));
      await tester.pump();

      expect(find.text('НОВЫЙ НОМЕР'), findsOneWidget);
      expect(find.text('Введите новый номер'), findsOneWidget);
      expect(find.text('Пришлём на него код в SMS. Заказы и бонусы сохранятся.'), findsOneWidget);
      expect(find.text('Получить код'), findsOneWidget);

      await tester.tap(find.text('Получить код'));
      await tester.pump();
      expect(find.text('Введите номер полностью: +7 ··· ··· ·· ··'), findsOneWidget);

      await tester.pumpWidget(_wrap(const ProfileChangePhoneOtpPage(phone: '+7 701 555 44 33')));
      await tester.pump();

      expect(find.text('НОВЫЙ НОМЕР'), findsOneWidget);
      expect(find.text('Код из SMS'), findsOneWidget);
      expect(find.text('Отправили на +7 701 555 44 33'), findsOneWidget);
      expect(find.text('Подтвердить'), findsOneWidget);
      expect(find.text('Отправить код ещё раз через 00:45'), findsOneWidget);

      await tester.pumpWidget(const SizedBox.shrink());
    });

    testWidgets('ProfileAddressesPage renders empty state and address list', (tester) async {
      await tester.pumpWidget(_wrap(const ProfileAddressesPage()));
      await tester.pump();

      expect(find.text('АДРЕСА'), findsOneWidget);
      expect(find.text('Адресов пока нет'), findsOneWidget);
      expect(find.text('Добавьте адрес, и он подставится при оформлении заказа.'), findsOneWidget);
      expect(find.text('Добавить адрес'), findsOneWidget);
    });
  });
}
