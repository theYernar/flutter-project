import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sartoria/src/core/constant/localization/localization.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_greeting_section.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_guest_menu_section.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_guest_section.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_loyalty_card.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_menu_section.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_orders_section.dart';

Widget _wrap(Widget child) {
  return MaterialApp(
    locale: const Locale('ru'),
    theme: AppTheme.light,
    localizationsDelegates: Localization.localizationDelegates,
    supportedLocales: Localization.supportedLocales,
    home: Scaffold(body: SingleChildScrollView(child: child)),
  );
}

void main() {
  group('Profile States Layout', () {
    testWidgets('Guest view renders sign-in CTA and guest menu items', (tester) async {
      var signInTapped = false;

      await tester.pumpWidget(
        _wrap(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfileGuestSection(onSignInTap: () => signInTapped = true),
              const Gap(28),
              ProfileGuestMenuSection(
                onFittingTap: () {},
                onDeliveryAndReturnsTap: () {},
                onContactUsTap: () {},
              ),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Войдите в профиль'), findsOneWidget);
      expect(
        find.text('Заказы, бонусы Elemento Club и избранное будут под рукой.'),
        findsOneWidget,
      );
      expect(find.text('Войти или зарегистрироваться'), findsOneWidget);
      expect(find.text('Запись на примерку в бутике'), findsOneWidget);
      expect(find.text('Доставка и возврат'), findsOneWidget);
      expect(find.text('Связаться с нами'), findsOneWidget);

      await tester.tap(find.text('Войти или зарегистрироваться'));
      await tester.pump();
      expect(signInTapped, isTrue);
    });

    testWidgets('New client view renders 0 bonuses and empty orders card', (tester) async {
      var catalogTapped = false;

      await tester.pumpWidget(
        _wrap(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfileGreetingSection(userName: 'Алия', onEditTap: () {}),
              const Gap(20),
              ProfileLoyaltyCard(
                loyalty: const {
                  'club_name': 'Elemento Club',
                  'tier': 'Silver',
                  'bonuses': 0,
                  'next_tier_remaining': 0,
                  'currency': '₸',
                },
                onTap: () {},
              ),
              const Gap(26),
              ProfileOrdersSection(
                orders: const [],
                onAllOrdersTap: () {},
                onOrderTap: (_) {},
                onGoToCatalogTap: () => catalogTapped = true,
              ),
              const Gap(24),
              ProfileMenuSection(
                isStylistOnline: true,
                onStylistTap: () {},
                onFittingTap: () {},
                onAddressesAndPaymentTap: () {},
                onReturnsTap: () {},
              ),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Алия'), findsOneWidget);
      expect(find.byIcon(Icons.edit_outlined), findsOneWidget);
      expect(find.text('0'), findsOneWidget);
      expect(find.text('бонусов · первые придут после покупки'), findsOneWidget);
      expect(find.text('Мои заказы'), findsOneWidget);
      expect(find.text('Все'), findsNothing);
      expect(find.text('Здесь появятся ваши заказы'), findsOneWidget);
      expect(find.text('Перейти в каталог'), findsOneWidget);
      expect(find.text('Адреса и оплата'), findsOneWidget);
      expect(find.text('Возвраты'), findsOneWidget);

      await tester.tap(find.text('Перейти в каталог'));
      await tester.pump();
      expect(catalogTapped, isTrue);
    });

    testWidgets('Full profile view renders bonuses progress, orders, and menu', (tester) async {
      await tester.pumpWidget(
        _wrap(
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProfileGreetingSection(userName: 'Айгерим', onEditTap: () {}),
              const Gap(20),
              ProfileLoyaltyCard(
                loyalty: const {
                  'club_name': 'Elemento Club',
                  'tier': 'Gold',
                  'bonuses': 12450,
                  'next_tier_remaining': 45000,
                  'currency': '₸',
                },
                onTap: () {},
              ),
              const Gap(26),
              ProfileOrdersSection(
                orders: const [
                  {
                    'id': 'order_1',
                    'status_title': 'Заказ в пути',
                    'status_subtitle': 'Приедет завтра',
                    'image_url': '',
                  },
                ],
                onAllOrdersTap: () {},
                onOrderTap: (_) {},
                onGoToCatalogTap: () {},
              ),
              const Gap(24),
              ProfileMenuSection(
                isStylistOnline: true,
                onStylistTap: () {},
                onFittingTap: () {},
                onAddressesAndPaymentTap: () {},
                onReturnsTap: () {},
              ),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Айгерим'), findsOneWidget);
      expect(find.text('Gold'), findsOneWidget);
      expect(find.text('12 450'), findsOneWidget);
      expect(find.text('бонусов · до следующего уровня 45 000 ₸'), findsOneWidget);
      expect(find.text('Мои заказы'), findsOneWidget);
      expect(find.text('Все'), findsOneWidget);
      expect(find.text('Заказ в пути'), findsOneWidget);
      expect(find.text('Личный стилист'), findsOneWidget);
      expect(find.text('Онлайн'), findsOneWidget);
      expect(find.text('Адреса и оплата'), findsOneWidget);
      expect(find.text('Возвраты'), findsOneWidget);
    });
  });
}
