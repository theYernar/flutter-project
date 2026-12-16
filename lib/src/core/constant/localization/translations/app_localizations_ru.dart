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
}
