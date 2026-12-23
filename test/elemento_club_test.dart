import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sartoria/src/core/constant/localization/localization.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/feature/profile/data/profile_mock_data.dart';
import 'package:sartoria/src/feature/profile/ui/pages/club_bonus_history_page.dart';
import 'package:sartoria/src/feature/profile/ui/pages/club_tiers_page.dart';
import 'package:sartoria/src/feature/profile/ui/pages/elemento_club_page.dart';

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
  final loyalty = profileMockData['loyalty'] as Map<String, dynamic>;

  group('Elemento Club Pages Layout', () {
    testWidgets('ElementoClubPage renders card, tier progress, privileges, and links', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(ElementoClubPage(loyalty: loyalty)));
      await tester.pump();

      expect(find.text('ELEMENTO CLUB'), findsOneWidget);
      expect(find.text('12 450'), findsOneWidget);
      expect(find.text('Gold'), findsNWidgets(2));
      expect(find.text('Platinum'), findsOneWidget);
      expect(find.text('Осталось купить на 45 000 ₸'), findsOneWidget);
      expect(find.text('Ваши привилегии'), findsOneWidget);
      expect(find.text('7 % бонусами с покупок'), findsOneWidget);
      expect(find.text('Личный стилист'), findsOneWidget);
      expect(find.text('Ранний доступ к распродажам'), findsOneWidget);
      expect(find.text('История бонусов'), findsOneWidget);
      expect(find.text('Уровни клуба'), findsOneWidget);
    });

    testWidgets('ClubTiersPage renders tier cards with current tier badge', (tester) async {
      await tester.pumpWidget(_wrap(ClubTiersPage(loyalty: loyalty)));
      await tester.pump();

      expect(find.text('УРОВНИ КЛУБА'), findsOneWidget);
      expect(find.text('Уровень зависит от суммы покупок за год.'), findsOneWidget);
      expect(find.text('Silver'), findsOneWidget);
      expect(find.text('Gold'), findsOneWidget);
      expect(find.text('Platinum'), findsOneWidget);
      expect(find.text('Ваш уровень'), findsOneWidget);
    });

    testWidgets('ClubBonusHistoryPage renders balance, expiry, and transactions', (tester) async {
      await tester.pumpWidget(_wrap(ClubBonusHistoryPage(loyalty: loyalty)));
      await tester.pump();

      expect(find.text('ИСТОРИЯ БОНУСОВ'), findsOneWidget);
      expect(find.text('12 450'), findsOneWidget);
      expect(find.text('1 200 сгорят 1 июня'), findsOneWidget);
      expect(find.text('Покупка, заказ № 78104'), findsOneWidget);
      expect(find.text('+ 4 823'), findsOneWidget);
      expect(find.text('Списание при оплате'), findsOneWidget);
      expect(find.text('– 2 000'), findsOneWidget);
      expect(find.text('Подарок ко дню рождения'), findsOneWidget);
      expect(find.text('Возврат, заказ № 77890'), findsOneWidget);
    });

    testWidgets('ClubBonusHistoryPage renders empty state when no transactions', (tester) async {
      await tester.pumpWidget(
        _wrap(const ClubBonusHistoryPage(loyalty: {'bonuses': 0, 'transactions': []})),
      );
      await tester.pump();

      expect(find.text('ИСТОРИЯ БОНУСОВ'), findsOneWidget);
      expect(find.text('Бонусов пока нет'), findsOneWidget);
      expect(
        find.text('Начислим их после первой покупки. Ими можно оплатить часть следующей.'),
        findsOneWidget,
      );
      expect(find.text('Перейти в каталог'), findsOneWidget);
    });
  });
}
