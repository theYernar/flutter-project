// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get navCatalog => 'Каталог';

  @override
  String get navSelection => 'Подборка';

  @override
  String get navFavorite => 'Избранное';

  @override
  String get navCart => 'Корзина';

  @override
  String get homePhotoshoots => 'Фотосессии';

  @override
  String get homeAllShoots => 'Все съёмки';

  @override
  String get homeNewArrivals => 'Новинки недели';

  @override
  String get homeViewAll => 'Смотреть все';

  @override
  String get commonRetry => 'Повторить';

  @override
  String get searchHint => 'Платье, жакет, кашемир...';

  @override
  String get searchRecentQueries => 'Недавние запросы';

  @override
  String get searchClear => 'Очистить';

  @override
  String get searchRecentlyViewed => 'Вы недавно смотрели';

  @override
  String get searchEmptyResults => 'По вашему запросу ничего не найдено';

  @override
  String get profileTitle => 'ПРОФИЛЬ';

  @override
  String get profileGreetingMorning => 'Доброе утро';

  @override
  String get profileGreetingAfternoon => 'Добрый день';

  @override
  String get profileGreetingEvening => 'Добрый вечер';

  @override
  String profileBonusesSubtitle(Object amount, Object currency) {
    return 'бонусов · до следующего уровня $amount $currency';
  }

  @override
  String get profileMyOrders => 'Мои заказы';

  @override
  String get profileAll => 'Все';

  @override
  String get profilePersonalStylist => 'Личный стилист';

  @override
  String get profileOnline => 'Онлайн';

  @override
  String get profileOffline => 'Офлайн';

  @override
  String get profileBoutiqueFitting => 'Запись на примерку в бутике';

  @override
  String get profileBonusesEmptySubtitle => 'бонусов · первые придут после покупки';

  @override
  String get profileOrdersEmptyTitle => 'Здесь появятся ваши заказы';

  @override
  String get profileGoToCatalog => 'Перейти в каталог';

  @override
  String get profileAddressesAndPayment => 'Адреса и оплата';

  @override
  String get profileReturns => 'Возвраты';

  @override
  String get profileGuestTitle => 'Войдите в профиль';

  @override
  String get profileGuestSubtitle => 'Заказы, бонусы Elemento Club и избранное будут под рукой.';

  @override
  String get profileGuestSignInButton => 'Войти или зарегистрироваться';

  @override
  String get profileDeliveryAndReturns => 'Доставка и возврат';

  @override
  String get profileContactUs => 'Связаться с нами';

  @override
  String get ordersPageTitle => 'МОИ ЗАКАЗЫ';

  @override
  String get ordersTabActive => 'Активные';

  @override
  String get ordersTabCompleted => 'Завершённые';

  @override
  String ordersNumberLabel(Object number) {
    return 'Заказ № $number';
  }

  @override
  String ordersDetailHeader(Object number) {
    return 'ЗАКАЗ № $number';
  }

  @override
  String get ordersRatePurchase => 'Оценить покупку';

  @override
  String get ordersEmptyActiveTitle => 'Активных заказов нет';

  @override
  String get ordersEmptyActiveSubtitle =>
      'Когда вы что-нибудь закажете, здесь будет видно, где посылка.';

  @override
  String get ordersEmptyCompletedTitle => 'Завершённых заказов нет';

  @override
  String get ordersEmptyCompletedSubtitle => 'Здесь появятся доставленные и отменённые заказы.';

  @override
  String get ordersDeliveryCourier => 'Доставка курьером';

  @override
  String get ordersDeliveryPickup => 'Самовывоз';

  @override
  String ordersRecipientLabel(Object name) {
    return 'Получатель: $name';
  }

  @override
  String get ordersSummaryItems => 'Товары';

  @override
  String get ordersSummaryDelivery => 'Доставка';

  @override
  String get ordersSummaryDeliveryFree => 'Бесплатно';

  @override
  String get ordersSummaryPayment => 'Оплата';

  @override
  String ordersSummaryPaymentCard(Object last4) {
    return 'Карта ···· $last4';
  }

  @override
  String get ordersSummaryTotal => 'Итого';

  @override
  String get ordersElectronicReceipt => 'Электронный чек';

  @override
  String get ordersActionCancel => 'Отменить';

  @override
  String ordersCancelDialogTitle(String number) {
    return 'Отменить заказ № $number?';
  }

  @override
  String get ordersCancelDialogTitlePlain => 'Отменить заказ?';

  @override
  String get ordersCancelDialogSubtitle =>
      'Это действие нельзя отменить. Если передумаете, заказ нужно будет оформить заново.';

  @override
  String get ordersCancelDialogConfirm => 'Отменить заказ';

  @override
  String get ordersCancelDialogKeep => 'Оставить';

  @override
  String get ordersActionContact => 'Связаться';

  @override
  String get ordersActionReturn => 'Вернуть';

  @override
  String get ordersActionRate => 'Оценить';

  @override
  String get returnHeaderTitle => 'ВОЗВРАТ';

  @override
  String get returnsPageTitle => 'ВОЗВРАТЫ';

  @override
  String get returnWhatTitle => 'Что вернуть?';

  @override
  String returnUntilSubtitle(Object date) {
    return 'Вернуть можно до $date';
  }

  @override
  String get returnReasonTitle => 'Почему возвращаете?';

  @override
  String get returnReasonSize => 'Не подошёл размер';

  @override
  String get returnReasonStyleOrColor => 'Не подошёл фасон или цвет';

  @override
  String get returnReasonDefect => 'Есть брак';

  @override
  String get returnReasonDefectHint => 'Попросим фото';

  @override
  String get returnReasonOther => 'Другая причина';

  @override
  String get returnHandoffTitle => 'Как передать';

  @override
  String get returnHandoffCourier => 'Заберёт курьер';

  @override
  String get returnHandoffBoutique => 'Принесу в бутик';

  @override
  String get returnBoutiqueAddress => 'Алматы, пр. Достык, 134 · Бутик Elemento78';

  @override
  String get returnSubmitButton => 'Оформить возврат';

  @override
  String get returnSuccessTitle => 'Возврат оформлен';

  @override
  String returnSuccessCourierSubtitle(Object amount, Object currency, Object period, Object slot) {
    return 'Курьер приедет $slot. Вернём $amount $currency на карту в течение $period после проверки.';
  }

  @override
  String returnSuccessBoutiqueSubtitle(Object amount, Object currency, Object period) {
    return 'Ждём вас в бутике. Вернём $amount $currency на карту в течение $period после проверки.';
  }

  @override
  String get returnSuccessSlotDefault => 'завтра, 10–14';

  @override
  String get returnSuccessPeriodDefault => '3–5 дней';

  @override
  String get returnsEmptyTitle => 'Возвратов нет';

  @override
  String get returnsEmptySubtitle => 'Оформить возврат можно в деталях доставленного заказа.';

  @override
  String get reviewHeaderTitle => 'ОТЗЫВ';

  @override
  String get reviewQuestionTitle => 'Как вам вещь?';

  @override
  String get reviewFitTitle => 'Как сел размер';

  @override
  String get reviewFitSmall => 'Маломерит';

  @override
  String get reviewFitTrue => 'В размер';

  @override
  String get reviewFitLarge => 'Большемерит';

  @override
  String get reviewCommentLabel => 'Отзыв, по желанию';

  @override
  String get reviewCommentHint => 'Расскажите о ткани и посадке';

  @override
  String get reviewAddPhoto => 'Добавить фото';

  @override
  String get reviewSubmitButton => 'Отправить отзыв';

  @override
  String get reviewSuccessTitle => 'Спасибо за отзыв';

  @override
  String get reviewSuccessSubtitle =>
      'Опубликуем его после проверки. Он поможет другим выбрать размер.';

  @override
  String get commonDone => 'Готово';

  @override
  String get clubHeaderTitle => 'ELEMENTO CLUB';

  @override
  String clubRemainingSpend(Object amount, Object currency) {
    return 'Осталось купить на $amount $currency';
  }

  @override
  String get clubPrivilegesTitle => 'Ваши привилегии';

  @override
  String clubPrivilegeCashback(Object percent) {
    return '$percent % бонусами с покупок';
  }

  @override
  String get clubPrivilegeEarlySale => 'Ранний доступ к распродажам';

  @override
  String get clubBonusHistoryTitle => 'История бонусов';

  @override
  String get clubBonusHistoryHeaderTitle => 'ИСТОРИЯ БОНУСОВ';

  @override
  String get clubTiersTitle => 'Уровни клуба';

  @override
  String get clubTiersHeaderTitle => 'УРОВНИ КЛУБА';

  @override
  String clubTiersSubtitle(Object period) {
    return 'Уровень зависит от суммы покупок за $period.';
  }

  @override
  String get clubTiersDefaultPeriod => 'год';

  @override
  String get clubYourTierBadge => 'Ваш уровень';

  @override
  String clubBonusesExpiring(Object amount, Object date) {
    return '$amount сгорят $date';
  }

  @override
  String get clubHistoryEmptyTitle => 'Бонусов пока нет';

  @override
  String get clubHistoryEmptySubtitle =>
      'Начислим их после первой покупки. Ими можно оплатить часть следующей.';

  @override
  String get profileMyDataTitle => 'МОИ ДАННЫЕ';

  @override
  String get profileChangePhoneAction => 'Сменить';

  @override
  String get profilePhoneLoginHint => 'По этому номеру вы входите';

  @override
  String get profileEmailLabel => 'E-mail';

  @override
  String get profileEmailErrorInvalid => 'Введите e-mail полностью, например name@mail.kz';

  @override
  String get profileBirthdayLabel => 'Дата рождения';

  @override
  String get profileBirthdayHint => 'ДД.ММ.ГГГГ';

  @override
  String get profileBirthdayBonusHint => 'Поздравим бонусами';

  @override
  String get profileDataSaved => 'Данные сохранены';

  @override
  String get profileNewPhoneTitle => 'НОВЫЙ НОМЕР';

  @override
  String get profileNewPhoneHeading => 'Введите новый номер';

  @override
  String get profileNewPhoneSubtitle => 'Пришлём на него код в SMS. Заказы и бонусы сохранятся.';

  @override
  String get profileGetCode => 'Получить код';

  @override
  String get profileAddressesHeaderTitle => 'АДРЕСА';

  @override
  String get profileAddressesEmptyTitle => 'Адресов пока нет';

  @override
  String get profileAddressesEmptySubtitle =>
      'Добавьте адрес, и он подставится при оформлении заказа.';

  @override
  String get profileAddAddressButton => 'Добавить адрес';

  @override
  String get settingsTitle => 'НАСТРОЙКИ';

  @override
  String get settingsSectionApp => 'Приложение';

  @override
  String get settingsLanguage => 'Язык';

  @override
  String get settingsCountryAndCurrency => 'Страна и валюта';

  @override
  String get settingsCountryKazakhstan => 'Казахстан, ₸';

  @override
  String get settingsDocuments => 'Документы';

  @override
  String get settingsSectionAccount => 'Аккаунт';

  @override
  String get settingsLogout => 'Выйти';

  @override
  String get settingsDeleteAccount => 'Удалить аккаунт';

  @override
  String get settingsLanguageSheetTitle => 'Язык приложения';

  @override
  String get settingsLogoutSheetTitle => 'Выйти из аккаунта?';

  @override
  String get settingsLogoutSheetSubtitle =>
      'Заказы и бонусы сохранятся. Чтобы войти снова, понадобится код из SMS.';

  @override
  String get settingsStayButton => 'Остаться';

  @override
  String get deleteAccountHeaderTitle => 'УДАЛИТЬ АККАУНТ';

  @override
  String get deleteAccountTitle => 'Что пропадёт';

  @override
  String get deleteAccountSubtitle => 'Восстановить аккаунт не получится.';

  @override
  String deleteAccountLoseBonuses(Object bonuses, Object tier) {
    return '$bonuses бонусов и уровень $tier';
  }

  @override
  String get deleteAccountLoseFavorites => 'Избранное и сохранённые образы';

  @override
  String get deleteAccountLoseOrders => 'История заказов в приложении';

  @override
  String get deleteAccountLoseAddresses => 'Адреса и карты';

  @override
  String get deleteAccountConfirmCheckbox => 'Понимаю, что данные удалятся навсегда';

  @override
  String get saleTitle => 'SALE';

  @override
  String get saleEmptyResults => 'В этой категории пока нет товаров со скидкой';

  @override
  String get catalogTitle => 'КАТАЛОГ';

  @override
  String catalogItemsCount(Object count) {
    return '$count изделий';
  }

  @override
  String get catalogEmptyCategory => 'В этой категории пока нет изделий';

  @override
  String get filterTitle => 'Фильтры';

  @override
  String get filterSort => 'Сортировка';

  @override
  String get filterSortRecommended => 'Рекомендуем';

  @override
  String get filterSortNewest => 'Новинки';

  @override
  String get filterSortPriceAsc => 'Сначала дешевле';

  @override
  String get filterSortPriceDesc => 'Сначала дороже';

  @override
  String get filterSize => 'Размер';

  @override
  String get filterColor => 'Цвет';

  @override
  String get filterColorGrey => 'Серый';

  @override
  String get filterColorGraphite => 'Графит';

  @override
  String get filterColorChocolate => 'Шоколад';

  @override
  String get filterColorMilk => 'Молочный';

  @override
  String get filterColorBlack => 'Чёрный';

  @override
  String get filterPrice => 'Цена, ₸';

  @override
  String get filterPriceFrom => 'от';

  @override
  String get filterPriceTo => 'до';

  @override
  String get filterLength => 'Длина';

  @override
  String get filterLengthMini => 'Мини';

  @override
  String get filterLengthMidi => 'Миди';

  @override
  String get filterLengthMaxi => 'Макси';

  @override
  String get filterReset => 'Сбросить';

  @override
  String filterShowItems(Object count) {
    return 'Показать $count изделий';
  }

  @override
  String productColorLabel(Object color) {
    return 'Цвет: $color';
  }

  @override
  String get productSizeGuide => 'Таблица размеров';

  @override
  String productOutOfStockSize(Object size) {
    return '$size нет в наличии';
  }

  @override
  String get productAddToCart => 'Добавить в корзину';

  @override
  String get productTryWithAi => 'Примерить с ИИ';

  @override
  String get productDescription => 'ОПИСАНИЕ';

  @override
  String get productComposition => 'СОСТАВ';

  @override
  String get productCare => 'УХОД';

  @override
  String get productOnModel => 'НА МОДЕЛИ';

  @override
  String get productDeliveryAndPayment => 'Доставка и оплата';

  @override
  String get productReturnPolicy => 'Возврат';

  @override
  String productSizeLabel(Object size) {
    return 'Размер $size';
  }

  @override
  String get productInCartShort => 'В корзину';

  @override
  String get productAddedToCartTitle => 'Добавлено в корзину';

  @override
  String get productContinueShopping => 'Продолжить покупки';

  @override
  String productGoToCartWithCount(Object count) {
    return 'В корзину · $count';
  }

  @override
  String get productWearWith => 'С этим носят';

  @override
  String get favoriteTitle => 'ИЗБРАННОЕ';

  @override
  String get favoriteSelect => 'Выбрать';

  @override
  String get favoriteCancel => 'Отмена';

  @override
  String favoriteDeleteCount(Object count) {
    return 'Удалить ($count)';
  }

  @override
  String favoriteTabItems(Object count) {
    return 'Вещи · $count';
  }

  @override
  String favoriteTabLooks(Object count) {
    return 'Образы · $count';
  }

  @override
  String favoritePriceDropNotice(Object count) {
    return 'Цена снизилась у $count вещи';
  }

  @override
  String get favoriteEmptyTitle => 'Пока ничего нет';

  @override
  String get favoriteEmptySubtitle =>
      'Нажимайте на сердечко на фото — вещи и образы сохранятся здесь.';

  @override
  String get favoriteGoToCatalog => 'Перейти в каталог';

  @override
  String get favoriteLooksSubtitle => 'Образы, которые вы сохранили в ИИ-примерке';

  @override
  String get favoriteAiLookBadge => 'Ваш образ · ИИ';

  @override
  String get favoriteBuyLook => 'Купить образ';

  @override
  String get favoriteChooseSize => 'Выберите размер';

  @override
  String favoriteAddToCartWithSize(Object size) {
    return 'Добавить в корзину · $size';
  }

  @override
  String get cartTitle => 'КОРЗИНА';

  @override
  String cartItemsBadge(Object count) {
    return '$count вещи';
  }

  @override
  String get cartEmptyTitle => 'В корзине пусто';

  @override
  String get cartEmptySubtitle => 'Добавьте вещи из каталога или из избранного.';

  @override
  String get cartFromFavorites => 'Из избранного';

  @override
  String get cartPromoCode => 'Промокод';

  @override
  String get cartPromoHint => 'Введите промокод';

  @override
  String get cartPromoApply => 'Применить';

  @override
  String cartProductsCount(Object count) {
    return 'Товары, $count шт.';
  }

  @override
  String cartDiscountLabel(Object code) {
    return 'Скидка ($code)';
  }

  @override
  String get cartDelivery => 'Доставка';

  @override
  String get cartDeliveryNextStep => 'на следующем шаге';

  @override
  String get cartTotal => 'Итого';

  @override
  String cartCheckout(Object amount, Object currency) {
    return 'Оформить заказ · $amount $currency';
  }

  @override
  String get checkoutTitle => 'ОФОРМЛЕНИЕ';

  @override
  String get checkoutDeliveryMethod => 'Способ получения';

  @override
  String get checkoutCourier => 'Курьером';

  @override
  String get checkoutPickup => 'Самовывоз';

  @override
  String get checkoutDeliveryAddress => 'Адрес доставки';

  @override
  String get checkoutPickupAddress => 'Пункт самовывоза';

  @override
  String get checkoutAddressHint => 'Город, улица, дом, квартира';

  @override
  String get checkoutWhenToDeliver => 'Когда привезти';

  @override
  String get checkoutWhenToPickup => 'Когда заберёте';

  @override
  String get checkoutRecipient => 'Получатель';

  @override
  String get checkoutRecipientNameHint => 'Имя и фамилия';

  @override
  String get checkoutRecipientPhoneHint => '+7 700 000 00 00';

  @override
  String get checkoutPayment => 'Оплата';

  @override
  String get checkoutPayButton => 'Оплатить';

  @override
  String get checkoutSave => 'Сохранить';

  @override
  String get orderSuccessTitle => 'ЗАКАЗ';

  @override
  String get orderSuccessHeading => 'Спасибо!\nЗаказ оформлен';

  @override
  String orderSuccessMeta(Object amount, Object count, Object currency, Object number) {
    return 'Заказ № $number · $count вещи · $amount $currency';
  }

  @override
  String orderSuccessCourierDelivery(Object slot) {
    return 'Курьер привезёт $slot';
  }

  @override
  String orderSuccessPickupReady(Object slot) {
    return 'Самовывоз: $slot';
  }

  @override
  String get orderSuccessTrackOrder => 'Отследить заказ';

  @override
  String get checkoutAddDeliveryAddress => 'Добавьте адрес доставки';

  @override
  String get checkoutTimeAfterAddress => 'Время появится после выбора адреса';

  @override
  String get checkoutAddRecipient => 'Добавьте получателя';

  @override
  String get checkoutSelectPayment => 'Выберите способ оплаты';

  @override
  String get checkoutMissingAll => 'Добавьте адрес, получателя и оплату';

  @override
  String get checkoutMissingAddress => 'адрес';

  @override
  String get checkoutMissingRecipient => 'получателя';

  @override
  String get checkoutMissingPayment => 'оплату';

  @override
  String checkoutMissingPrefix(Object items) {
    return 'Добавьте $items';
  }

  @override
  String get addressPageTitle => 'АДРЕС';

  @override
  String addressChangeOnMap(Object city) {
    return '$city · изменить на карте';
  }

  @override
  String get addressCityLabel => 'Город';

  @override
  String get addressStreetLabel => 'Улица, дом';

  @override
  String get addressApartment => 'Квартира';

  @override
  String get addressEntrance => 'Подъезд';

  @override
  String get addressFloor => 'Этаж';

  @override
  String get addressIntercom => 'Домофон';

  @override
  String get addressIntercomHint => 'Код или номер';

  @override
  String get addressCourierComment => 'Комментарий курьеру';

  @override
  String get addressCourierCommentHint => 'Например: позвонить за час';

  @override
  String get addressLabelTitle => 'Назвать адрес';

  @override
  String get addressLabelHome => 'Дом';

  @override
  String get addressLabelWork => 'Работа';

  @override
  String get addressLabelOther => 'Другое';

  @override
  String get addressSaveButton => 'Сохранить адрес';

  @override
  String get myAddressesTitle => 'МОИ АДРЕСА';

  @override
  String get myAddressesNewTitle => 'Новый адрес';

  @override
  String get myAddressesNewSubtitle => 'Найти на карте или ввести вручную';

  @override
  String get myAddressesDeliverHere => 'Доставить сюда';

  @override
  String get recipientPageTitle => 'ПОЛУЧАТЕЛЬ';

  @override
  String get recipientFirstName => 'Имя';

  @override
  String get recipientLastName => 'Фамилия';

  @override
  String get recipientPhone => 'Телефон';

  @override
  String get recipientIsSelf => 'Получатель — это я';

  @override
  String get recipientCourierCallHint => 'Курьер позвонит на этот номер перед доставкой';

  @override
  String get paymentPageTitle => 'ОПЛАТА';

  @override
  String get paymentMyCards => 'Мои карты';

  @override
  String paymentCardPrimaryExpiry(Object expiry) {
    return 'Основная · до $expiry';
  }

  @override
  String paymentCardExpiry(Object expiry) {
    return 'до $expiry';
  }

  @override
  String get paymentAddCard => 'Добавить карту';

  @override
  String get paymentOtherMethods => 'Другие способы';

  @override
  String get paymentSecurityNote => 'Данные карты хранит платёжный сервис, не магазин';

  @override
  String get paymentDone => 'Готово';

  @override
  String get paymentCardNumberLabel => 'Номер карты';

  @override
  String get paymentCardExpiryLabel => 'Срок';

  @override
  String get paymentCardCvvLabel => 'CVV';

  @override
  String get newCardPageTitle => 'НОВАЯ КАРТА';

  @override
  String get paymentCardExpiryHint => 'ММ/ГГ';

  @override
  String get paymentCardCvcLabel => 'CVC';

  @override
  String get newCardSaveForFuture => 'Сохранить карту для следующих покупок';

  @override
  String get newCardEncryptedNote => 'Данные передаются в зашифрованном виде';

  @override
  String get paymentPrimaryCard => 'Основная карта';

  @override
  String get paymentFailedTitle => 'Оплата не прошла';

  @override
  String paymentFailedCardMessage(Object card) {
    return 'Банк отклонил платёж по карте $card.\nДеньги не списаны, заказ сохранён.';
  }

  @override
  String get paymentFailedGenericMessage =>
      'Не удалось провести оплату.\nДеньги не списаны, заказ сохранён.';

  @override
  String get paymentFailedPayAnotherCard => 'Оплатить другой картой';

  @override
  String get paymentFailedTryAgain => 'Попробовать ещё раз';

  @override
  String get selectionTitle => 'ПОДБОРКА';

  @override
  String get selectionAiTryOnBadge => 'ИИ-примерка';

  @override
  String get selectionOnboardingTitle => 'Примерьте всё на себе';

  @override
  String get selectionOnboardingSubtitle =>
      'Селфи и фото в полный рост — и любая вещь Elemento78 на вас, как в примерочной.';

  @override
  String get selectionCreateLook => 'Создать мой образ';

  @override
  String get selectionTryOnModel => 'Пока без фото — примерить на модели';

  @override
  String get selectionPhotoPrivacy => 'Фото видно только вам';

  @override
  String get selectionCreatingLook => 'Создаём ваш образ...';

  @override
  String get selectionTryingOn => 'Примеряем...';

  @override
  String get selectionOnModelBadge => 'На модели';

  @override
  String selectionAddToCartWithSize(Object size) {
    return 'В корзину · $size';
  }

  @override
  String selectionInCartWithSize(Object size) {
    return 'В корзине · $size';
  }

  @override
  String selectionSizeByPhoto(Object size) {
    return 'Ваш размер по фото — $size';
  }

  @override
  String get selectionTryOtherItems => 'Примерить другие вещи';

  @override
  String get selectionFromCatalog => 'Из\nкаталога';

  @override
  String selectionAddedToast(Object size, Object title) {
    return 'Добавлено в корзину · $title, $size';
  }

  @override
  String get photoshootWatchVideo => 'Смотреть фильм со съёмки';

  @override
  String get photoshootInThisShoot => 'Вещи из съёмки';

  @override
  String videoItemsInClip(Object count) {
    return 'В ролике $count вещи';
  }

  @override
  String get lookbookTitle => 'ЛУКБУК';

  @override
  String get lookbookBuyLook => 'Купить образ';

  @override
  String get lookbookTryAi => 'Примерить с ИИ';

  @override
  String get authPhoneTitle => 'Вход или регистрация';

  @override
  String get authPhoneSubtitle => 'Введите номер телефона, пришлём код в SMS.';

  @override
  String get authPhoneLabel => 'Телефон';

  @override
  String get authPhoneErrorIncomplete => 'Введите номер полностью: +7 ··· ··· ·· ··';

  @override
  String get authContinue => 'Продолжить';

  @override
  String get authOtpTitle => 'Код из SMS';

  @override
  String authOtpSubtitle(Object phone) {
    return 'Отправили на $phone';
  }

  @override
  String get authOtpErrorInvalid => 'Код не подошёл. Проверьте SMS или запросите новый';

  @override
  String get authConfirm => 'Подтвердить';

  @override
  String authResendCountdown(Object time) {
    return 'Отправить код ещё раз через $time';
  }

  @override
  String get authResendAction => 'Отправить код ещё раз';

  @override
  String get authNameTitle => 'Как вас зовут?';

  @override
  String get authNameSubtitle => 'Этого номера у нас ещё нет. Осталось имя, и аккаунт готов.';

  @override
  String get authNameLabel => 'Имя';

  @override
  String get authNameErrorEmpty => 'Введите имя';

  @override
  String get authConsentPrefix => 'Принимаю ';

  @override
  String get authConsentTerms => 'Пользовательское соглашение';

  @override
  String get authConsentAnd => ' и ';

  @override
  String get authConsentPrivacy => 'Политику конфиденциальности';

  @override
  String get authConsentSuffix => '';

  @override
  String get authCreateAccount => 'Создать аккаунт';

  @override
  String get authTermsTitle => 'Пользовательское соглашение';

  @override
  String get authPrivacyTitle => 'Политика конфиденциальности';

  @override
  String get authLegalPlaceholderBody => 'Полный текст документа доступен на сайте elemento78.kz.';

  @override
  String get clubTierTermsPending => 'Условия уточняются';

  @override
  String get cartItemUnavailable =>
      'Товара нет в таком количестве — уменьшите количество или уберите вещь';

  @override
  String cartItemMaxQuantityExceeded(int count) {
    return 'Доступно максимум $count шт.';
  }

  @override
  String get contactCopied => 'Скопировано';

  @override
  String get contactPhoneLabel => 'Телефон';

  @override
  String get contactBoutiqueAddress => 'Адрес бутика';

  @override
  String get contactWhatsapp => 'WhatsApp';

  @override
  String get contactTelegram => 'Telegram';
}
