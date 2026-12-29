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
  String get profileBonusesEmptySubtitle => 'бонус · алғашқылары сатып алғаннан кейін түседі';

  @override
  String get profileOrdersEmptyTitle => 'Тапсырыстарыңыз осында көрінеді';

  @override
  String get profileGoToCatalog => 'Каталогқа өту';

  @override
  String get profileAddressesAndPayment => 'Мекенжайлар мен төлем';

  @override
  String get profileReturns => 'Қайтарулар';

  @override
  String get profileGuestTitle => 'Профильге кіріңіз';

  @override
  String get profileGuestSubtitle =>
      'Тапсырыстар, Elemento Club бонустары және таңдаулылар әрқашан қолыңызда.';

  @override
  String get profileGuestSignInButton => 'Кіру немесе тіркелу';

  @override
  String get profileDeliveryAndReturns => 'Жеткізу және қайтару';

  @override
  String get profileContactUs => 'Бізбен байланысу';

  @override
  String get ordersPageTitle => 'МЕНІҢ ТАПСЫРЫСТАРЫМ';

  @override
  String get ordersTabActive => 'Белсенді';

  @override
  String get ordersTabCompleted => 'Аяқталған';

  @override
  String ordersNumberLabel(Object number) {
    return '№ $number тапсырыс';
  }

  @override
  String ordersDetailHeader(Object number) {
    return '№ $number ТАПСЫРЫС';
  }

  @override
  String get ordersRatePurchase => 'Сатып алуды бағалау';

  @override
  String get ordersEmptyActiveTitle => 'Белсенді тапсырыстар жоқ';

  @override
  String get ordersEmptyActiveSubtitle =>
      'Бірдеңе тапсырыс бергенде, сәлемдеменің қайда екенін осы жерден көресіз.';

  @override
  String get ordersEmptyCompletedTitle => 'Аяқталған тапсырыстар жоқ';

  @override
  String get ordersEmptyCompletedSubtitle =>
      'Жеткізілген және болдырылмаған тапсырыстар осында көрінеді.';

  @override
  String get ordersDeliveryCourier => 'Курьермен жеткізу';

  @override
  String get ordersDeliveryPickup => 'Өзі алып кету';

  @override
  String ordersRecipientLabel(Object name) {
    return 'Алушы: $name';
  }

  @override
  String get ordersSummaryItems => 'Тауарлар';

  @override
  String get ordersSummaryDelivery => 'Жеткізу';

  @override
  String get ordersSummaryDeliveryFree => 'Тегін';

  @override
  String get ordersSummaryPayment => 'Төлем';

  @override
  String ordersSummaryPaymentCard(Object last4) {
    return 'Карта ···· $last4';
  }

  @override
  String get ordersSummaryTotal => 'Барлығы';

  @override
  String get ordersElectronicReceipt => 'Электронды чек';

  @override
  String get ordersActionCancel => 'Болдырмау';

  @override
  String ordersCancelDialogTitle(String number) {
    return '№ $number тапсырысты болдырмау керек пе?';
  }

  @override
  String get ordersCancelDialogTitlePlain => 'Тапсырысты болдырмау керек пе?';

  @override
  String get ordersCancelDialogSubtitle =>
      'Бұл әрекетті кері қайтару мүмкін емес. Ойыңызды өзгертсеңіз, тапсырысты қайта рәсімдеу қажет болады.';

  @override
  String get ordersCancelDialogConfirm => 'Тапсырысты болдырмау';

  @override
  String get ordersCancelDialogKeep => 'Қалдыру';

  @override
  String get ordersActionContact => 'Байланысу';

  @override
  String get ordersActionReturn => 'Қайтару';

  @override
  String get ordersActionRate => 'Бағалау';

  @override
  String get returnHeaderTitle => 'ҚАЙТАРУ';

  @override
  String get returnsPageTitle => 'ҚАЙТАРУЛАР';

  @override
  String get returnWhatTitle => 'Нені қайтару керек?';

  @override
  String returnUntilSubtitle(Object date) {
    return '$date дейін қайтаруға болады';
  }

  @override
  String get returnReasonTitle => 'Неліктен қайтарасыз?';

  @override
  String get returnReasonSize => 'Өлшемі сәйкес келмеді';

  @override
  String get returnReasonStyleOrColor => 'Пішімі немесе түсі ұнамады';

  @override
  String get returnReasonDefect => 'Ақау бар';

  @override
  String get returnReasonDefectHint => 'Фото сұраймыз';

  @override
  String get returnReasonOther => 'Басқа себеп';

  @override
  String get returnHandoffTitle => 'Қалай тапсырасыз';

  @override
  String get returnHandoffCourier => 'Курьер алып кетеді';

  @override
  String get returnHandoffBoutique => 'Бутикке өзім әкелемін';

  @override
  String get returnBoutiqueAddress => 'Алматы, Достық даңғ., 134 · Elemento78 бутигі';

  @override
  String get returnSubmitButton => 'Қайтаруды рәсімдеу';

  @override
  String get returnSuccessTitle => 'Қайтару рәсімделді';

  @override
  String returnSuccessCourierSubtitle(Object amount, Object currency, Object period, Object slot) {
    return 'Курьер $slot келеді. Тексеруден кейін $period ішінде $amount $currency картаңызға қайтарамыз.';
  }

  @override
  String returnSuccessBoutiqueSubtitle(Object amount, Object currency, Object period) {
    return 'Бутикте күтеміз. Тексеруден кейін $period ішінде $amount $currency картаңызға қайтарамыз.';
  }

  @override
  String get returnSuccessSlotDefault => 'ертең, 10–14';

  @override
  String get returnSuccessPeriodDefault => '3–5 күн';

  @override
  String get returnsEmptyTitle => 'Қайтарулар жоқ';

  @override
  String get returnsEmptySubtitle =>
      'Қайтаруды жеткізілген тапсырыстың мәліметтерінде рәсімдеуге болады.';

  @override
  String get reviewHeaderTitle => 'ПІКІР';

  @override
  String get reviewQuestionTitle => 'Бұйым қалай болды?';

  @override
  String get reviewFitTitle => 'Өлшемі қалай отырды';

  @override
  String get reviewFitSmall => 'Кішілеу';

  @override
  String get reviewFitTrue => 'Дәл өлшем';

  @override
  String get reviewFitLarge => 'Үлкендеу';

  @override
  String get reviewCommentLabel => 'Пікір, қалауыңызша';

  @override
  String get reviewCommentHint => 'Матасы мен отырысы туралы жазыңыз';

  @override
  String get reviewAddPhoto => 'Фото қосу';

  @override
  String get reviewSubmitButton => 'Пікір жіберу';

  @override
  String get reviewSuccessTitle => 'Пікіріңізге рақмет';

  @override
  String get reviewSuccessSubtitle =>
      'Тексеруден кейін жариялаймыз. Ол басқаларға өлшем таңдауға көмектеседі.';

  @override
  String get commonDone => 'Дайын';

  @override
  String get clubHeaderTitle => 'ELEMENTO CLUB';

  @override
  String clubRemainingSpend(Object amount, Object currency) {
    return '$amount $currency сатып алу қалды';
  }

  @override
  String get clubPrivilegesTitle => 'Сіздің артықшылықтарыңыз';

  @override
  String clubPrivilegeCashback(Object percent) {
    return 'Сатып алулардан $percent % бонус';
  }

  @override
  String get clubPrivilegeEarlySale => 'Жеңілдіктерге ерте қолжетімділік';

  @override
  String get clubBonusHistoryTitle => 'Бонустар тарихы';

  @override
  String get clubBonusHistoryHeaderTitle => 'БОНУСТАР ТАРИХЫ';

  @override
  String get clubTiersTitle => 'Клуб деңгейлері';

  @override
  String get clubTiersHeaderTitle => 'КЛУБ ДЕҢГЕЙЛЕРІ';

  @override
  String clubTiersSubtitle(Object period) {
    return 'Деңгей $period ішіндегі сатып алу сомасына байланысты.';
  }

  @override
  String get clubTiersDefaultPeriod => 'жыл';

  @override
  String get clubYourTierBadge => 'Сіздің деңгейіңіз';

  @override
  String clubBonusesExpiring(Object amount, Object date) {
    return '$amount бонус $date күйіп кетеді';
  }

  @override
  String get clubHistoryEmptyTitle => 'Бонустар әзірге жоқ';

  @override
  String get clubHistoryEmptySubtitle =>
      'Алғашқы сатып алудан кейін есептеледі. Олармен келесі тапсырыстың бір бөлігін төлеуге болады.';

  @override
  String get profileMyDataTitle => 'МЕНІҢ ДЕРЕКТЕРІМ';

  @override
  String get profileChangePhoneAction => 'Өзгерту';

  @override
  String get profilePhoneLoginHint => 'Осы нөмірмен кіресіз';

  @override
  String get profileEmailLabel => 'E-mail';

  @override
  String get profileEmailErrorInvalid => 'Толық e-mail енгізіңіз, мысалы name@mail.kz';

  @override
  String get profileBirthdayLabel => 'Туған күні';

  @override
  String get profileBirthdayHint => 'КК.АА.ЖЖЖЖ';

  @override
  String get profileBirthdayBonusHint => 'Туған күніңізге бонус сыйлаймыз';

  @override
  String get profileDataSaved => 'Деректер сақталды';

  @override
  String get profileNewPhoneTitle => 'ЖАҢА НӨМІР';

  @override
  String get profileNewPhoneHeading => 'Жаңа нөмірді енгізіңіз';

  @override
  String get profileNewPhoneSubtitle =>
      'Оған SMS арқылы код жібереміз. Тапсырыстар мен бонустар сақталады.';

  @override
  String get profileGetCode => 'Код алу';

  @override
  String get profileAddressesHeaderTitle => 'МЕКЕНЖАЙЛАР';

  @override
  String get profileAddressesEmptyTitle => 'Мекенжайлар әзірге жоқ';

  @override
  String get profileAddressesEmptySubtitle =>
      'Мекенжай қосыңыз, ол тапсырыс рәсімдеуде автоматты түрде қойылады.';

  @override
  String get profileAddAddressButton => 'Мекенжай қосу';

  @override
  String get settingsTitle => 'БАПТАУЛАР';

  @override
  String get settingsSectionApp => 'Қосымша';

  @override
  String get settingsLanguage => 'Тіл';

  @override
  String get settingsCountryAndCurrency => 'Ел және валюта';

  @override
  String get settingsCountryKazakhstan => 'Қазақстан, ₸';

  @override
  String get settingsDocuments => 'Құжаттар';

  @override
  String get settingsSectionAccount => 'Аккаунт';

  @override
  String get settingsLogout => 'Шығу';

  @override
  String get settingsDeleteAccount => 'Аккаунтты жою';

  @override
  String get settingsLanguageSheetTitle => 'Қосымша тілі';

  @override
  String get settingsLogoutSheetTitle => 'Аккаунттан шығу керек пе?';

  @override
  String get settingsLogoutSheetSubtitle =>
      'Тапсырыстар мен бонустар сақталады. Қайта кіру үшін SMS коды қажет болады.';

  @override
  String get settingsStayButton => 'Қалу';

  @override
  String get deleteAccountHeaderTitle => 'АККАУНТТЫ ЖОЮ';

  @override
  String get deleteAccountTitle => 'Не жоғалады';

  @override
  String get deleteAccountSubtitle => 'Аккаунтты қалпына келтіру мүмкін болмайды.';

  @override
  String deleteAccountLoseBonuses(Object bonuses, Object tier) {
    return '$bonuses бонус және $tier деңгейі';
  }

  @override
  String get deleteAccountLoseFavorites => 'Таңдаулылар мен сақталған образдар';

  @override
  String get deleteAccountLoseOrders => 'Қосымшадағы тапсырыстар тарихы';

  @override
  String get deleteAccountLoseAddresses => 'Мекенжайлар мен карталар';

  @override
  String get deleteAccountConfirmCheckbox => 'Деректердің біржола жойылатынын түсінемін';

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

  @override
  String get authPhoneTitle => 'Кіру немесе тіркелу';

  @override
  String get authPhoneSubtitle => 'Телефон нөміріңізді енгізіңіз, SMS арқылы код жібереміз.';

  @override
  String get authPhoneLabel => 'Телефон';

  @override
  String get authPhoneErrorIncomplete => 'Нөмірді толық енгізіңіз: +7 ··· ··· ·· ··';

  @override
  String get authContinue => 'Жалғастыру';

  @override
  String get authOtpTitle => 'SMS коды';

  @override
  String authOtpSubtitle(Object phone) {
    return '$phone нөміріне жібердік';
  }

  @override
  String get authOtpErrorInvalid => 'Код сәйкес келмеді. SMS-ті тексеріңіз немесе жаңасын сұраңыз';

  @override
  String get authConfirm => 'Растау';

  @override
  String authResendCountdown(Object time) {
    return 'Кодты $time кейін қайта жіберу';
  }

  @override
  String get authResendAction => 'Кодты қайта жіберу';

  @override
  String get authNameTitle => 'Есіміңіз кім?';

  @override
  String get authNameSubtitle => 'Бұл нөмір бізде әлі жоқ. Есіміңізді енгізсеңіз, аккаунт дайын.';

  @override
  String get authNameLabel => 'Есіміңіз';

  @override
  String get authNameErrorEmpty => 'Есіміңізді енгізіңіз';

  @override
  String get authConsentPrefix => 'Мен ';

  @override
  String get authConsentTerms => 'Пайдаланушы келісімін';

  @override
  String get authConsentAnd => ' және ';

  @override
  String get authConsentPrivacy => 'Құпиялылық саясатын';

  @override
  String get authConsentSuffix => ' қабылдаймын';

  @override
  String get authCreateAccount => 'Аккаунт жасау';

  @override
  String get authTermsTitle => 'Пайдаланушы келісімі';

  @override
  String get authPrivacyTitle => 'Құпиялылық саясаты';

  @override
  String get authLegalPlaceholderBody => 'Құжаттың толық мәтіні elemento78.kz сайтында қолжетімді.';

  @override
  String get clubTierTermsPending => 'Шарттары нақтылануда';

  @override
  String get cartItemUnavailable => 'Бұл мөлшерде тауар жоқ — санын азайтыңыз немесе алып тастаңыз';

  @override
  String cartItemMaxQuantityExceeded(int count) {
    return 'Ең көбі $count дана қолжетімді';
  }

  @override
  String get contactCopied => 'Көшірілді';

  @override
  String get contactPhoneLabel => 'Телефон';

  @override
  String get contactBoutiqueAddress => 'Бутик мекенжайы';

  @override
  String get contactWhatsapp => 'WhatsApp';

  @override
  String get contactTelegram => 'Telegram';
}
