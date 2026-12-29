import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/feature/profile/bloc/profile_orders_cubit.dart';
import 'package:sartoria/src/feature/profile/ui/pages/order_detail_page.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_order_list_card.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_orders_empty_view.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_orders_tabs.dart';

import 'helpers/fake_repositories.dart';
import 'helpers/profile_test_fixtures.dart';

Widget _wrap(Widget child) => wrapWithTestApp(child);

void main() {
  final mockOrders = (profileMockData['orders'] as List<dynamic>)
      .whereType<Map<String, dynamic>>()
      .toList();

  group('ProfileOrdersCubit', () {
    test('separates active and completed orders and switches tabs', () async {
      final cubit = ProfileOrdersCubit(repository: FakeProfileRepository(data: profileMockData));

      await cubit.loadOrders();
      expect(cubit.state.hasLoaded, isTrue);
      expect(cubit.state.activeOrders, hasLength(2));
      expect(cubit.state.completedOrders, hasLength(2));
      expect(cubit.state.visibleOrders, hasLength(2));

      cubit.selectTab(ProfileOrdersTab.completed);
      expect(cubit.state.selectedTab, ProfileOrdersTab.completed);
      expect(cubit.state.visibleOrders, hasLength(2));

      await cubit.close();
    });
  });

  group('Orders List & Empty State Layout', () {
    testWidgets('renders segmented tabs, active/completed cards, and empty view', (tester) async {
      var selectedTab = ProfileOrdersTab.active;

      await tester.pumpWidget(
        _wrap(
          Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  ProfileOrdersTabs(
                    selectedTab: selectedTab,
                    onTabSelected: (tab) => selectedTab = tab,
                  ),
                  const Gap(16),
                  ProfileOrderListCard(order: mockOrders[0], onTap: () {}),
                  const Gap(14),
                  ProfileOrderListCard(order: mockOrders[2], onTap: () {}, onRateTap: () {}),
                  const Gap(14),
                  ProfileOrderListCard(order: mockOrders[3], onTap: () {}),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Активные'), findsOneWidget);
      expect(find.text('Завершённые'), findsOneWidget);
      expect(find.text('В пути'), findsOneWidget);
      expect(find.text('Приедет завтра, 10–14'), findsOneWidget);
      expect(find.text('Заказ № 78412'), findsOneWidget);
      expect(find.text('54 900 ₸'), findsOneWidget);

      expect(find.text('Доставлен'), findsOneWidget);
      expect(find.text('Оценить покупку'), findsOneWidget);
      expect(find.text('Отменён'), findsOneWidget);
      expect(find.text('5 мая · деньги вернули на карту'), findsOneWidget);

      await tester.tap(find.text('Завершённые'));
      await tester.pump();
      expect(selectedTab, ProfileOrdersTab.completed);
    });

    testWidgets('renders empty active orders view with catalog CTA', (tester) async {
      var catalogTapped = false;

      await tester.pumpWidget(
        _wrap(
          Scaffold(
            body: ProfileOrdersEmptyView(
              tab: ProfileOrdersTab.active,
              onGoToCatalogTap: () => catalogTapped = true,
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Активных заказов нет'), findsOneWidget);
      expect(
        find.text('Когда вы что-нибудь закажете, здесь будет видно, где посылка.'),
        findsOneWidget,
      );
      expect(find.text('Перейти в каталог'), findsOneWidget);

      await tester.tap(find.text('Перейти в каталог'));
      await tester.pump();
      expect(catalogTapped, isTrue);
    });
  });

  group('OrderDetailPage Layout', () {
    testWidgets('renders in-transit order with timeline, delivery card, and active actions', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(OrderDetailPage(order: mockOrders[0])));
      await tester.pump();

      expect(find.text('ЗАКАЗ № 78412'), findsOneWidget);
      expect(find.text('Приедет завтра'), findsOneWidget);
      expect(find.text('С 10 до 14, курьер позвонит заранее'), findsOneWidget);
      expect(find.text('Оформлен'), findsOneWidget);
      expect(find.text('Собран'), findsOneWidget);
      expect(find.text('В пути'), findsOneWidget);
      expect(find.text('Доставлен'), findsOneWidget);
      expect(find.text('Платье-футляр миди'), findsOneWidget);
      expect(find.text('S · графит'), findsOneWidget);
      expect(find.text('Доставка курьером'), findsOneWidget);
      expect(find.text('Получатель: Айгерим'), findsOneWidget);
      expect(find.text('Отменить'), findsOneWidget);
      expect(find.text('Связаться'), findsOneWidget);
      expect(find.text('Электронный чек'), findsNothing);
    });

    testWidgets('renders delivered order with payment summary, receipt, and delivered actions', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(OrderDetailPage(order: mockOrders[2])));
      await tester.pump();

      expect(find.text('ЗАКАЗ № 78104'), findsOneWidget);
      expect(find.text('Доставлен'), findsOneWidget);
      expect(find.text('12 мая, 15:40'), findsOneWidget);
      expect(find.text('Жакет-платье с запахом'), findsOneWidget);
      expect(find.text('M · шоколад'), findsOneWidget);
      expect(find.text('Товары'), findsOneWidget);
      expect(find.text('Доставка'), findsOneWidget);
      expect(find.text('Бесплатно'), findsOneWidget);
      expect(find.text('Оплата'), findsOneWidget);
      expect(find.text('Карта ···· 4242'), findsOneWidget);
      expect(find.text('Итого'), findsOneWidget);
      expect(find.text('Электронный чек'), findsOneWidget);
      expect(find.text('Вернуть'), findsOneWidget);
      expect(find.text('Оценить'), findsOneWidget);
      expect(find.text('Оформлен'), findsNothing);
    });

    testWidgets('shows confirmation alert before cancelling an active order', (tester) async {
      await tester.pumpWidget(_wrap(OrderDetailPage(order: mockOrders[0])));
      await tester.pump();

      await tester.tap(find.text('Отменить'));
      await tester.pumpAndSettle();

      expect(find.text('Отменить заказ № 78412?'), findsOneWidget);
      expect(find.text('Отменить заказ'), findsOneWidget);
      expect(find.text('Оставить'), findsOneWidget);

      await tester.tap(find.text('Оставить'));
      await tester.pumpAndSettle();

      expect(find.text('Отменить заказ № 78412?'), findsNothing);
      expect(find.text('Отменить'), findsOneWidget);

      await tester.tap(find.text('Отменить'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Отменить заказ'));
      await tester.pumpAndSettle();

      expect(find.text('Отменить заказ № 78412?'), findsNothing);
      expect(find.text('Отменить'), findsNothing);
    });
  });
}
