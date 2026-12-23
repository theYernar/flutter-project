import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sartoria/src/core/constant/localization/localization.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/feature/app/bloc/app_bloc.dart';
import 'package:sartoria/src/feature/app/bloc/locale_cubit.dart';
import 'package:sartoria/src/feature/auth/data/auth_repository.dart';
import 'package:sartoria/src/feature/profile/bloc/delete_account_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/pages/delete_account_page.dart';
import 'package:sartoria/src/feature/profile/ui/pages/profile_settings_page.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/settings_language_sheet.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/settings_logout_sheet.dart';

final class _FakeAuthRepository implements IAuthRepository {
  bool authenticated = true;
  final StreamController<void> _controller = StreamController<void>.broadcast();

  @override
  bool get isAuthenticated => authenticated;

  @override
  String? get accessToken => authenticated ? 'token' : null;

  @override
  String? get currentUserName => 'Айгерим';

  @override
  Stream<void> get sessionExpired => _controller.stream;

  @override
  Future<void> saveLocalSession({required String userName}) async {
    authenticated = true;
  }

  @override
  Future<void> logout() async {
    authenticated = false;
  }

  @override
  void notifySessionExpired() {}

  @override
  Future<void> dispose() => _controller.close();
}

Widget _wrapWithProviders(
  Widget child, {
  required AppBloc appBloc,
  required LocaleCubit localeCubit,
}) {
  return MultiBlocProvider(
    providers: [
      BlocProvider<AppBloc>.value(value: appBloc),
      BlocProvider<LocaleCubit>.value(value: localeCubit),
    ],
    child: BlocBuilder<LocaleCubit, Locale>(
      builder: (_, locale) {
        return MaterialApp(
          locale: locale,
          theme: AppTheme.light,
          localizationsDelegates: Localization.localizationDelegates,
          supportedLocales: Localization.supportedLocales,
          home: child,
        );
      },
    ),
  );
}

void main() {
  group('LocaleCubit & DeleteAccountCubit', () {
    test('LocaleCubit switches app locale', () async {
      final cubit = LocaleCubit();
      expect(cubit.state.languageCode, 'ru');

      cubit.setLocale(const Locale('kk'));
      expect(cubit.state.languageCode, 'kk');

      cubit.setLocale(const Locale('en'));
      expect(cubit.state.languageCode, 'en');

      await cubit.close();
    });

    test('DeleteAccountCubit toggles confirmation', () async {
      final cubit = DeleteAccountCubit();
      expect(cubit.state.isConfirmed, isFalse);

      cubit.toggleConfirmation();
      expect(cubit.state.isConfirmed, isTrue);

      await cubit.close();
    });
  });

  group('Settings & Delete Account Pages Layout', () {
    testWidgets('ProfileSettingsPage renders app and account sections and language sheet', (
      tester,
    ) async {
      final authRepo = _FakeAuthRepository();
      final appBloc = AppBloc(authRepository: authRepo)..add(const AppEvent.started());
      final localeCubit = LocaleCubit();
      addTearDown(() async {
        await appBloc.close();
        await localeCubit.close();
        await authRepo.dispose();
      });
      await tester.pump();

      await tester.pumpWidget(
        _wrapWithProviders(
          const ProfileSettingsPage(bonuses: 12450),
          appBloc: appBloc,
          localeCubit: localeCubit,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('НАСТРОЙКИ'), findsOneWidget);
      expect(find.text('Приложение'), findsOneWidget);
      expect(find.text('Язык'), findsOneWidget);
      expect(find.text('Русский'), findsOneWidget);
      expect(find.text('Страна и валюта'), findsOneWidget);
      expect(find.text('Казахстан, ₸'), findsOneWidget);
      expect(find.text('Документы'), findsOneWidget);
      expect(find.text('Аккаунт'), findsOneWidget);
      expect(find.text('Выйти'), findsOneWidget);
      expect(find.text('Удалить аккаунт'), findsOneWidget);

      await tester.tap(find.text('Язык'));
      await tester.pumpAndSettle();

      expect(find.text('Язык приложения'), findsOneWidget);
      expect(find.text('Қазақша'), findsOneWidget);
      expect(find.text('English'), findsOneWidget);

      await tester.tap(find.text('English'));
      await tester.pump();
      await tester.tap(find.text('Сохранить'));
      await tester.pumpAndSettle();

      expect(localeCubit.state.languageCode, 'en');
      expect(find.text('SETTINGS'), findsOneWidget);
    });

    testWidgets('SettingsLogoutSheet renders confirmation and buttons', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ru'),
          theme: AppTheme.light,
          localizationsDelegates: Localization.localizationDelegates,
          supportedLocales: Localization.supportedLocales,
          home: const Scaffold(body: SettingsLogoutSheet()),
        ),
      );
      await tester.pump();

      expect(find.text('Выйти из аккаунта?'), findsOneWidget);
      expect(
        find.text('Заказы и бонусы сохранятся. Чтобы войти снова, понадобится код из SMS.'),
        findsOneWidget,
      );
      expect(find.text('Выйти'), findsOneWidget);
      expect(find.text('Остаться'), findsOneWidget);
    });

    testWidgets('DeleteAccountPage renders consequences, checkbox, and destructive CTA', (
      tester,
    ) async {
      final authRepo = _FakeAuthRepository();
      final appBloc = AppBloc(authRepository: authRepo)..add(const AppEvent.started());
      final localeCubit = LocaleCubit();
      addTearDown(() async {
        await appBloc.close();
        await localeCubit.close();
        await authRepo.dispose();
      });

      await tester.pumpWidget(
        _wrapWithProviders(
          const DeleteAccountPage(bonuses: 12450),
          appBloc: appBloc,
          localeCubit: localeCubit,
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('УДАЛИТЬ АККАУНТ'), findsOneWidget);
      expect(find.text('Что пропадёт'), findsOneWidget);
      expect(find.text('Восстановить аккаунт не получится.'), findsOneWidget);
      expect(find.text('12 450 бонусов и уровень Gold'), findsOneWidget);
      expect(find.text('Избранное и сохранённые образы'), findsOneWidget);
      expect(find.text('История заказов в приложении'), findsOneWidget);
      expect(find.text('Адреса и карты'), findsOneWidget);
      expect(find.text('Понимаю, что данные удалятся навсегда'), findsOneWidget);
      expect(find.text('Удалить аккаунт'), findsOneWidget);
      expect(find.byIcon(Icons.check_rounded), findsNothing);

      await tester.tap(find.text('Понимаю, что данные удалятся навсегда'));
      await tester.pump();
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
    });

    test('SettingsLanguageSheet displayNameForCode maps all locales', () {
      expect(SettingsLanguageSheet.displayNameForCode('kk'), 'Қазақша');
      expect(SettingsLanguageSheet.displayNameForCode('ru'), 'Русский');
      expect(SettingsLanguageSheet.displayNameForCode('en'), 'English');
    });
  });
}
