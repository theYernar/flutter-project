import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sartoria/src/core/constant/localization/localization.dart';
import 'package:sartoria/src/core/theme/resources.dart';
import 'package:sartoria/src/feature/profile/bloc/order_return_cubit.dart';
import 'package:sartoria/src/feature/profile/bloc/order_review_cubit.dart';
import 'package:sartoria/src/feature/profile/bloc/profile_returns_cubit.dart';
import 'package:sartoria/src/feature/profile/data/profile_mock_data.dart';
import 'package:sartoria/src/feature/profile/data/profile_repository.dart';
import 'package:sartoria/src/feature/profile/ui/pages/order_return_items_page.dart';
import 'package:sartoria/src/feature/profile/ui/pages/order_return_reason_page.dart';
import 'package:sartoria/src/feature/profile/ui/pages/order_return_success_page.dart';
import 'package:sartoria/src/feature/profile/ui/pages/order_review_page.dart';
import 'package:sartoria/src/feature/profile/ui/pages/order_review_success_page.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_order_list_card.dart';
import 'package:sartoria/src/feature/profile/ui/widgets/profile_status_result_view.dart';

final class _FakeProfileRepository implements IProfileRepository {
  const _FakeProfileRepository(this._data);

  final Map<String, dynamic> _data;

  @override
  Future<Map<String, dynamic>> getProfileData() async => _data;
}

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
  final mockOrders = (profileMockData['orders'] as List<dynamic>)
      .whereType<Map<String, dynamic>>()
      .toList();
  final deliveredOrder = mockOrders[2];
  final mockReturns = (profileMockData['returns'] as List<dynamic>)
      .whereType<Map<String, dynamic>>()
      .toList();

  group('Return & Review Cubits', () {
    test('OrderReturnCubit toggles items and updates reason & handoff', () async {
      final cubit = OrderReturnCubit(initialSelectedItemIds: {'item_4'});

      cubit.toggleItem('item_4');
      expect(cubit.state.selectedItemIds, isEmpty);
      cubit.toggleItem('item_4');
      expect(cubit.state.selectedItemIds, {'item_4'});

      cubit.selectReason(OrderReturnReason.defect);
      expect(cubit.state.reason, OrderReturnReason.defect);

      cubit.selectHandoff(OrderReturnHandoff.boutique);
      expect(cubit.state.handoff, OrderReturnHandoff.boutique);

      await cubit.close();
    });

    test('ProfileReturnsCubit loads returns from repository', () async {
      final cubit = ProfileReturnsCubit(repository: const _FakeProfileRepository(profileMockData));

      await cubit.loadReturns();
      expect(cubit.state.hasLoaded, isTrue);
      expect(cubit.state.returns, hasLength(2));

      await cubit.close();
    });

    test('OrderReviewCubit updates rating, fit, and comment', () async {
      final cubit = OrderReviewCubit();

      cubit.setRating(4);
      expect(cubit.state.rating, 4);

      cubit.selectFit(OrderReviewFit.trueToSize);
      expect(cubit.state.fit, OrderReviewFit.trueToSize);

      cubit.onCommentChanged('Отличная ткань');
      expect(cubit.state.comment, 'Отличная ткань');

      await cubit.close();
    });
  });

  group('Return & Review Pages Layout', () {
    testWidgets('OrderReturnItemsPage renders selectable item and toggles checkbox', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(OrderReturnItemsPage(order: deliveredOrder)));
      await tester.pump();

      expect(find.text('ВОЗВРАТ'), findsOneWidget);
      expect(find.text('Что вернуть?'), findsOneWidget);
      expect(find.text('Вернуть можно до 26 мая'), findsOneWidget);
      expect(find.text('Жакет-платье с запахом'), findsOneWidget);
      expect(find.byIcon(Icons.check_rounded), findsOneWidget);
      expect(find.text('Продолжить'), findsOneWidget);

      await tester.tap(find.text('Жакет-платье с запахом'));
      await tester.pump();
      expect(find.byIcon(Icons.check_rounded), findsNothing);
    });

    testWidgets('OrderReturnReasonPage renders all reasons and handoff options', (tester) async {
      await tester.pumpWidget(
        _wrap(
          OrderReturnReasonPage(
            order: deliveredOrder,
            selectedItems: (deliveredOrder['items'] as List<dynamic>)
                .whereType<Map<String, dynamic>>()
                .toList(),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Почему возвращаете?'), findsOneWidget);
      expect(find.text('Не подошёл размер'), findsOneWidget);
      expect(find.text('Не подошёл фасон или цвет'), findsOneWidget);
      expect(find.text('Есть брак'), findsOneWidget);
      expect(find.text('Попросим фото'), findsOneWidget);
      expect(find.text('Другая причина'), findsOneWidget);
      expect(find.text('Как передать'), findsOneWidget);
      expect(find.text('Заберёт курьер'), findsOneWidget);
      expect(find.text('Принесу в бутик'), findsOneWidget);
      expect(find.text('Оформить возврат'), findsOneWidget);
    });

    testWidgets('OrderReturnSuccessPage renders confirmation with formatted refund', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap(const OrderReturnSuccessPage(refundAmount: 68900)));
      await tester.pump();

      expect(find.text('ВОЗВРАТ'), findsOneWidget);
      expect(find.text('Возврат оформлен'), findsOneWidget);
      expect(
        find.text(
          'Курьер приедет завтра, 10–14. Вернём 68 900 ₸ на карту в течение 3–5 дней после проверки.',
        ),
        findsOneWidget,
      );
      expect(find.text('Готово'), findsOneWidget);
    });

    testWidgets('Returns list cards and empty returns state render correctly', (tester) async {
      await tester.pumpWidget(
        _wrap(
          Scaffold(
            body: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  ProfileOrderListCard(order: mockReturns[0], onTap: () {}),
                  const Gap(14),
                  ProfileOrderListCard(order: mockReturns[1], onTap: () {}),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Проверяем вещь'), findsOneWidget);
      expect(find.text('Деньги вернём до 24 мая'), findsOneWidget);
      expect(find.text('Деньги вернули'), findsOneWidget);
      expect(find.text('8 мая'), findsOneWidget);

      await tester.pumpWidget(
        _wrap(
          Scaffold(
            body: ProfileStatusResultView(
              icon: Icons.undo_rounded,
              title: 'Возвратов нет',
              subtitle: 'Оформить возврат можно в деталях доставленного заказа.',
              actionLabel: 'Мои заказы',
              onActionTap: () {},
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Возвратов нет'), findsOneWidget);
      expect(find.text('Мои заказы'), findsOneWidget);
    });

    testWidgets('OrderReviewPage and OrderReviewSuccessPage render review flow', (tester) async {
      await tester.pumpWidget(_wrap(OrderReviewPage(order: deliveredOrder)));
      await tester.pump();

      expect(find.text('ОТЗЫВ'), findsOneWidget);
      expect(find.text('Жакет-платье с запахом'), findsOneWidget);
      expect(find.text('Как вам вещь?'), findsOneWidget);
      expect(find.text('Как сел размер'), findsOneWidget);
      expect(find.text('Маломерит'), findsOneWidget);
      expect(find.text('В размер'), findsOneWidget);
      expect(find.text('Большемерит'), findsOneWidget);
      expect(find.text('Отзыв, по желанию'), findsOneWidget);
      expect(find.text('Добавить фото'), findsOneWidget);
      expect(find.text('Отправить отзыв'), findsOneWidget);

      await tester.tap(find.byIcon(Icons.star_outline_rounded).at(3));
      await tester.pump();
      expect(find.byIcon(Icons.star_rounded), findsNWidgets(4));

      await tester.pumpWidget(_wrap(const OrderReviewSuccessPage()));
      await tester.pump();

      expect(find.text('ОТЗЫВ'), findsOneWidget);
      expect(find.text('Спасибо за отзыв'), findsOneWidget);
      expect(
        find.text('Опубликуем его после проверки. Он поможет другим выбрать размер.'),
        findsOneWidget,
      );
      expect(find.text('Готово'), findsOneWidget);
    });
  });
}
