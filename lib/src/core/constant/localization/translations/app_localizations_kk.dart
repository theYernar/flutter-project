// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kazakh (`kk`).
class AppLocalizationsKk extends AppLocalizations {
  AppLocalizationsKk([String locale = 'kk']) : super(locale);

  @override
  String get navCatalog => 'Каталог';

  @override
  String get navSelection => 'Топтама';

  @override
  String get navFavorite => 'Таңдаулылар';

  @override
  String get navCart => 'Себет';

  @override
  String get homePhotoshoots => 'Фотосессиялар';

  @override
  String get homeAllShoots => 'Барлық түсірілімдер';

  @override
  String get homeNewArrivals => 'Апта жаңалықтары';

  @override
  String get homeViewAll => 'Барлығын көру';

  @override
  String get commonRetry => 'Қайталау';

  @override
  String get searchHint => 'Көйлек, жакет, кашемир...';

  @override
  String get searchRecentQueries => 'Соңғы сұраныстар';

  @override
  String get searchClear => 'Тазалау';

  @override
  String get searchRecentlyViewed => 'Жақында қаралғандар';

  @override
  String get searchEmptyResults => 'Сұранысыңыз бойынша ештеңе табылмады';

  @override
  String get profileTitle => 'ПРОФИЛЬ';

  @override
  String get profileGreetingMorning => 'Қайырлы таң';

  @override
  String get profileGreetingAfternoon => 'Қайырлы күн';

  @override
  String get profileGreetingEvening => 'Қайырлы кеш';

  @override
  String profileBonusesSubtitle(Object amount, Object currency) {
    return 'бонус · келесі деңгейге дейін $amount $currency';
  }

  @override
  String get profileMyOrders => 'Менің тапсырыстарым';

  @override
  String get profileAll => 'Барлығы';

  @override
  String get profilePersonalStylist => 'Жеке стилист';

  @override
  String get profileOnline => 'Онлайн';

  @override
  String get profileOffline => 'Офлайн';

  @override
  String get profileBoutiqueFitting => 'Бутикте өлшеп көруге жазылу';

  @override
  String get saleTitle => 'SALE';

  @override
  String get saleEmptyResults => 'Бұл санатта әзірге жеңілдікті тауарлар жоқ';

  @override
  String get catalogTitle => 'КАТАЛОГ';

  @override
  String catalogItemsCount(Object count) {
    return '$count бұйым';
  }

  @override
  String get catalogEmptyCategory => 'Бұл санатта әзірге бұйымдар жоқ';

  @override
  String get filterTitle => 'Сүзгілер';

  @override
  String get filterSort => 'Сұрыптау';

  @override
  String get filterSortRecommended => 'Ұсынылады';

  @override
  String get filterSortNewest => 'Жаңалықтар';

  @override
  String get filterSortPriceAsc => 'Алдымен арзан';

  @override
  String get filterSortPriceDesc => 'Алдымен қымбат';

  @override
  String get filterSize => 'Өлшем';

  @override
  String get filterColor => 'Түс';

  @override
  String get filterColorGrey => 'Сұр';

  @override
  String get filterColorGraphite => 'Графит';

  @override
  String get filterColorChocolate => 'Шоколад';

  @override
  String get filterColorMilk => 'Сүтті';

  @override
  String get filterColorBlack => 'Қара';

  @override
  String get filterPrice => 'Баға, ₸';

  @override
  String get filterPriceFrom => 'бастап';

  @override
  String get filterPriceTo => 'дейін';

  @override
  String get filterLength => 'Ұзындық';

  @override
  String get filterLengthMini => 'Мини';

  @override
  String get filterLengthMidi => 'Миди';

  @override
  String get filterLengthMaxi => 'Макси';

  @override
  String get filterReset => 'Тазалау';

  @override
  String filterShowItems(Object count) {
    return '$count бұйымды көрсету';
  }

  @override
  String productColorLabel(Object color) {
    return 'Түсі: $color';
  }

  @override
  String get productSizeGuide => 'Өлшем кестесі';

  @override
  String productOutOfStockSize(Object size) {
    return '$size қоймада жоқ';
  }

  @override
  String get productAddToCart => 'Себетке қосу';

  @override
  String get productTryWithAi => 'ЖИ-мен киіп көру';

  @override
  String get productDescription => 'СИПАТТАМА';

  @override
  String get productComposition => 'ҚҰРАМЫ';

  @override
  String get productCare => 'КҮТІМ';

  @override
  String get productOnModel => 'МОДЕЛЬДЕ';

  @override
  String get productDeliveryAndPayment => 'Жеткізу және төлем';

  @override
  String get productReturnPolicy => 'Қайтару';

  @override
  String productSizeLabel(Object size) {
    return 'Өлшем $size';
  }

  @override
  String get productInCartShort => 'Себетке';

  @override
  String get productAddedToCartTitle => 'Себетке қосылды';

  @override
  String get productContinueShopping => 'Сатып алуды жалғастыру';

  @override
  String productGoToCartWithCount(Object count) {
    return 'Себетке · $count';
  }

  @override
  String get productWearWith => 'Мұнымен бірге киеді';

  @override
  String get favoriteTitle => 'ТАҢДАУЛЫЛАР';

  @override
  String get favoriteSelect => 'Таңдау';

  @override
  String get favoriteCancel => 'Болдырмау';

  @override
  String favoriteDeleteCount(Object count) {
    return 'Жою ($count)';
  }

  @override
  String favoriteTabItems(Object count) {
    return 'Заттар · $count';
  }

  @override
  String favoriteTabLooks(Object count) {
    return 'Образдар · $count';
  }

  @override
  String favoritePriceDropNotice(Object count) {
    return '$count заттың бағасы төмендеді';
  }

  @override
  String get favoriteEmptyTitle => 'Әзірге ештеңе жоқ';

  @override
  String get favoriteEmptySubtitle =>
      'Фотодағы жүрекшені басыңыз — заттар мен образдар осында сақталады.';

  @override
  String get favoriteGoToCatalog => 'Каталогқа өту';

  @override
  String get favoriteLooksSubtitle => 'ЖИ-мен киіп көруде сақталған образдар';

  @override
  String get favoriteAiLookBadge => 'Сіздің образыңыз · ЖИ';

  @override
  String get favoriteBuyLook => 'Образды сатып алу';

  @override
  String get favoriteChooseSize => 'Өлшемді таңдаңыз';

  @override
  String favoriteAddToCartWithSize(Object size) {
    return 'Себетке қосу · $size';
  }

  @override
  String get cartTitle => 'СЕБЕТ';

  @override
  String cartItemsBadge(Object count) {
    return '$count зат';
  }

  @override
  String get cartEmptyTitle => 'Себет бос';

  @override
  String get cartEmptySubtitle => 'Каталогтан немесе таңдаулылардан заттар қосыңыз.';

  @override
  String get cartFromFavorites => 'Таңдаулылардан';

  @override
  String get cartPromoCode => 'Промокод';

  @override
  String get cartPromoHint => 'Промокодты енгізіңіз';

  @override
  String get cartPromoApply => 'Қолдану';

  @override
  String cartProductsCount(Object count) {
    return 'Тауарлар, $count дана';
  }

  @override
  String cartDiscountLabel(Object code) {
    return 'Жеңілдік ($code)';
  }

  @override
  String get cartDelivery => 'Жеткізу';

  @override
  String get cartDeliveryNextStep => 'келесі қадамда';

  @override
  String get cartTotal => 'Барлығы';

  @override
  String cartCheckout(Object amount, Object currency) {
    return 'Тапсырыс беру · $amount $currency';
  }

  @override
  String get checkoutTitle => 'РӘСІМДЕУ';

  @override
  String get checkoutDeliveryMethod => 'Алу тәсілі';

  @override
  String get checkoutCourier => 'Курьермен';

  @override
  String get checkoutPickup => 'Өзі алып кету';

  @override
  String get checkoutDeliveryAddress => 'Жеткізу мекенжайы';

  @override
  String get checkoutPickupAddress => 'Алып кету орны';

  @override
  String get checkoutAddressHint => 'Қала, көше, үй, пәтер';

  @override
  String get checkoutWhenToDeliver => 'Қашан жеткізу керек';

  @override
  String get checkoutWhenToPickup => 'Қашан аласыз';

  @override
  String get checkoutRecipient => 'Алушы';

  @override
  String get checkoutRecipientNameHint => 'Аты-жөні';

  @override
  String get checkoutRecipientPhoneHint => '+7 700 000 00 00';

  @override
  String get checkoutPayment => 'Төлем';

  @override
  String get checkoutPayButton => 'Төлеу';

  @override
  String get checkoutSave => 'Сақтау';

  @override
  String get orderSuccessTitle => 'ТАПСЫРЫС';

  @override
  String get orderSuccessHeading => 'Рақмет!\nТапсырыс рәсімделді';

  @override
  String orderSuccessMeta(Object amount, Object count, Object currency, Object number) {
    return '№ $number тапсырыс · $count зат · $amount $currency';
  }

  @override
  String orderSuccessCourierDelivery(Object slot) {
    return 'Курьер жеткізеді: $slot';
  }

  @override
  String orderSuccessPickupReady(Object slot) {
    return 'Өзі алып кету: $slot';
  }

  @override
  String get orderSuccessTrackOrder => 'Тапсырысты бақылау';

  @override
  String get checkoutAddDeliveryAddress => 'Жеткізу мекенжайын қосыңыз';

  @override
  String get checkoutTimeAfterAddress => 'Мекенжай таңдалғаннан кейін уақыт шығады';

  @override
  String get checkoutAddRecipient => 'Алушыны қосыңыз';

  @override
  String get checkoutSelectPayment => 'Төлем тәсілін таңдаңыз';

  @override
  String get checkoutMissingAll => 'Мекенжай, алушы және төлемді қосыңыз';

  @override
  String get checkoutMissingAddress => 'мекенжайды';

  @override
  String get checkoutMissingRecipient => 'алушыны';

  @override
  String get checkoutMissingPayment => 'төлемді';

  @override
  String checkoutMissingPrefix(Object items) {
    return 'Қосыңыз: $items';
  }

  @override
  String get addressPageTitle => 'МЕКЕНЖАЙ';

  @override
  String addressChangeOnMap(Object city) {
    return '$city · картадан өзгерту';
  }

  @override
  String get addressCityLabel => 'Қала';

  @override
  String get addressStreetLabel => 'Көше, үй';

  @override
  String get addressApartment => 'Пәтер';

  @override
  String get addressEntrance => 'Кіреберіс';

  @override
  String get addressFloor => 'Қабат';

  @override
  String get addressIntercom => 'Домофон';

  @override
  String get addressIntercomHint => 'Код немесе нөмір';

  @override
  String get addressCourierComment => 'Курьерге түсініктеме';

  @override
  String get addressCourierCommentHint => 'Мысалы: бір сағат бұрын қоңырау шалу';

  @override
  String get addressLabelTitle => 'Мекенжай атауы';

  @override
  String get addressLabelHome => 'Үй';

  @override
  String get addressLabelWork => 'Жұмыс';

  @override
  String get addressLabelOther => 'Басқа';

  @override
  String get addressSaveButton => 'Мекенжайды сақтау';

  @override
  String get myAddressesTitle => 'МЕНІҢ МЕКЕНЖАЙЛАРЫМ';

  @override
  String get myAddressesNewTitle => 'Жаңа мекенжай';

  @override
  String get myAddressesNewSubtitle => 'Картадан табу немесе қолмен енгізу';

  @override
  String get myAddressesDeliverHere => 'Осында жеткізу';

  @override
  String get recipientPageTitle => 'АЛУШЫ';

  @override
  String get recipientFirstName => 'Аты';

  @override
  String get recipientLastName => 'Тегі';

  @override
  String get recipientPhone => 'Телефон';

  @override
  String get recipientIsSelf => 'Алушы — өзім';

  @override
  String get recipientCourierCallHint => 'Курьер жеткізу алдында осы нөмірге қоңырау шалады';

  @override
  String get paymentPageTitle => 'ТӨЛЕМ';

  @override
  String get paymentMyCards => 'Менің карталарым';

  @override
  String paymentCardPrimaryExpiry(Object expiry) {
    return 'Негізгі · $expiry дейін';
  }

  @override
  String paymentCardExpiry(Object expiry) {
    return '$expiry дейін';
  }

  @override
  String get paymentAddCard => 'Карта қосу';

  @override
  String get paymentOtherMethods => 'Басқа тәсілдер';

  @override
  String get paymentSecurityNote => 'Карта деректерін дүкен емес, төлем сервисі сақтайды';

  @override
  String get paymentDone => 'Дайын';

  @override
  String get paymentCardNumberLabel => 'Карта нөмірі';

  @override
  String get paymentCardExpiryLabel => 'Мерзімі';

  @override
  String get paymentCardCvvLabel => 'CVV';

  @override
  String get newCardPageTitle => 'ЖАҢА КАРТА';

  @override
  String get paymentCardExpiryHint => 'АА/ЖЖ';

  @override
  String get paymentCardCvcLabel => 'CVC';

  @override
  String get newCardSaveForFuture => 'Келесі сатып алулар үшін картаны сақтау';

  @override
  String get newCardEncryptedNote => 'Деректер шифрланған түрде жіберіледі';

  @override
  String get paymentPrimaryCard => 'Негізгі карта';

  @override
  String get paymentFailedTitle => 'Төлем өтпеді';

  @override
  String paymentFailedCardMessage(Object card) {
    return 'Банк $card картасы бойынша төлемді қабылдамады.\nАқша шешілген жоқ, тапсырыс сақталды.';
  }

  @override
  String get paymentFailedGenericMessage =>
      'Төлемді жүргізу мүмкін болмады.\nАқша шешілген жоқ, тапсырыс сақталды.';

  @override
  String get paymentFailedPayAnotherCard => 'Басқа картамен төлеу';

  @override
  String get paymentFailedTryAgain => 'Қайта көру';

  @override
  String get selectionTitle => 'ТОПТАМА';

  @override
  String get selectionAiTryOnBadge => 'ЖИ-киіп көру';

  @override
  String get selectionOnboardingTitle => 'Бәрін өзіңізге киіп көріңіз';

  @override
  String get selectionOnboardingSubtitle =>
      'Селфи мен толық бойлы фото — Elemento78 кез келген бұйымы үстіңізде дәл киіп көру бөлмесіндегідей.';

  @override
  String get selectionCreateLook => 'Менің образымды жасау';

  @override
  String get selectionTryOnModel => 'Әзірге фотосыз — модельде көру';

  @override
  String get selectionPhotoPrivacy => 'Фото тек сізге ғана көрінеді';

  @override
  String get selectionCreatingLook => 'Образыңыз жасалуда...';

  @override
  String get selectionTryingOn => 'Киіп көрудеміз...';

  @override
  String get selectionOnModelBadge => 'Модельде';

  @override
  String selectionAddToCartWithSize(Object size) {
    return 'Себетке · $size';
  }

  @override
  String selectionInCartWithSize(Object size) {
    return 'Себетте · $size';
  }

  @override
  String selectionSizeByPhoto(Object size) {
    return 'Фото бойынша өлшеміңіз — $size';
  }

  @override
  String get selectionTryOtherItems => 'Басқа заттарды киіп көру';

  @override
  String get selectionFromCatalog => 'Каталогтан';

  @override
  String selectionAddedToast(Object size, Object title) {
    return 'Себетке қосылды · $title, $size';
  }

  @override
  String get photoshootWatchVideo => 'Түсірілім фильмін көру';

  @override
  String get photoshootInThisShoot => 'Түсірілімдегі заттар';

  @override
  String videoItemsInClip(Object count) {
    return 'Роликте $count зат';
  }

  @override
  String get lookbookTitle => 'ЛУКБУК';

  @override
  String get lookbookBuyLook => 'Образды сатып алу';

  @override
  String get lookbookTryAi => 'ЖИ-мен киіп көру';
}
