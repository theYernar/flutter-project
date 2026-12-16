// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get navCatalog => 'Catalog';

  @override
  String get navSelection => 'Selection';

  @override
  String get navFavorite => 'Favorites';

  @override
  String get navCart => 'Cart';

  @override
  String get homePhotoshoots => 'Photoshoots';

  @override
  String get homeAllShoots => 'All shoots';

  @override
  String get homeNewArrivals => 'New this week';

  @override
  String get homeViewAll => 'View all';

  @override
  String get commonRetry => 'Retry';

  @override
  String get searchHint => 'Dress, jacket, cashmere...';

  @override
  String get searchRecentQueries => 'Recent searches';

  @override
  String get searchClear => 'Clear';

  @override
  String get searchRecentlyViewed => 'Recently viewed';

  @override
  String get searchEmptyResults => 'No results found';

  @override
  String get profileTitle => 'PROFILE';

  @override
  String get profileGreetingMorning => 'Good morning';

  @override
  String get profileGreetingAfternoon => 'Good afternoon';

  @override
  String get profileGreetingEvening => 'Good evening';

  @override
  String profileBonusesSubtitle(Object amount, Object currency) {
    return 'bonuses · $amount $currency to next tier';
  }

  @override
  String get profileMyOrders => 'My orders';

  @override
  String get profileAll => 'All';

  @override
  String get profilePersonalStylist => 'Personal stylist';

  @override
  String get profileOnline => 'Online';

  @override
  String get profileOffline => 'Offline';

  @override
  String get profileBoutiqueFitting => 'Book a boutique fitting';

  @override
  String get saleTitle => 'SALE';

  @override
  String get saleEmptyResults => 'No discounted items in this category yet';

  @override
  String get catalogTitle => 'CATALOG';

  @override
  String catalogItemsCount(Object count) {
    return '$count items';
  }

  @override
  String get catalogEmptyCategory => 'No items in this category yet';

  @override
  String get filterTitle => 'Filters';

  @override
  String get filterSort => 'Sort by';

  @override
  String get filterSortRecommended => 'Recommended';

  @override
  String get filterSortNewest => 'New arrivals';

  @override
  String get filterSortPriceAsc => 'Price: low to high';

  @override
  String get filterSortPriceDesc => 'Price: high to low';

  @override
  String get filterSize => 'Size';

  @override
  String get filterColor => 'Color';

  @override
  String get filterColorGrey => 'Grey';

  @override
  String get filterColorGraphite => 'Graphite';

  @override
  String get filterColorChocolate => 'Chocolate';

  @override
  String get filterColorMilk => 'Cream';

  @override
  String get filterColorBlack => 'Black';

  @override
  String get filterPrice => 'Price, ₸';

  @override
  String get filterPriceFrom => 'from';

  @override
  String get filterPriceTo => 'to';

  @override
  String get filterLength => 'Length';

  @override
  String get filterLengthMini => 'Mini';

  @override
  String get filterLengthMidi => 'Midi';

  @override
  String get filterLengthMaxi => 'Maxi';

  @override
  String get filterReset => 'Reset';

  @override
  String filterShowItems(Object count) {
    return 'Show $count items';
  }

  @override
  String productColorLabel(Object color) {
    return 'Color: $color';
  }

  @override
  String get productSizeGuide => 'Size guide';

  @override
  String productOutOfStockSize(Object size) {
    return '$size out of stock';
  }

  @override
  String get productAddToCart => 'Add to cart';

  @override
  String get productTryWithAi => 'Try on with AI';

  @override
  String get productDescription => 'DESCRIPTION';

  @override
  String get productComposition => 'COMPOSITION';

  @override
  String get productCare => 'CARE';

  @override
  String get productOnModel => 'ON MODEL';

  @override
  String get productDeliveryAndPayment => 'Delivery & payment';

  @override
  String get productReturnPolicy => 'Returns';

  @override
  String productSizeLabel(Object size) {
    return 'Size $size';
  }

  @override
  String get productInCartShort => 'Add to cart';

  @override
  String get productAddedToCartTitle => 'Added to cart';

  @override
  String get productContinueShopping => 'Continue shopping';

  @override
  String productGoToCartWithCount(Object count) {
    return 'To cart · $count';
  }

  @override
  String get productWearWith => 'Wear with';

  @override
  String get favoriteTitle => 'FAVORITES';

  @override
  String get favoriteSelect => 'Select';

  @override
  String get favoriteCancel => 'Cancel';

  @override
  String favoriteDeleteCount(Object count) {
    return 'Delete ($count)';
  }

  @override
  String favoriteTabItems(Object count) {
    return 'Items · $count';
  }

  @override
  String favoriteTabLooks(Object count) {
    return 'Looks · $count';
  }

  @override
  String favoritePriceDropNotice(Object count) {
    return 'Price dropped on $count item';
  }

  @override
  String get favoriteEmptyTitle => 'Nothing here yet';

  @override
  String get favoriteEmptySubtitle =>
      'Tap the heart on any photo — items and looks will be saved here.';

  @override
  String get favoriteGoToCatalog => 'Go to catalog';

  @override
  String get favoriteLooksSubtitle => 'Looks you saved in AI try-on';

  @override
  String get favoriteAiLookBadge => 'Your look · AI';

  @override
  String get favoriteBuyLook => 'Buy look';

  @override
  String get favoriteChooseSize => 'Choose size';

  @override
  String favoriteAddToCartWithSize(Object size) {
    return 'Add to cart · $size';
  }

  @override
  String get cartTitle => 'CART';

  @override
  String cartItemsBadge(Object count) {
    return '$count items';
  }

  @override
  String get cartEmptyTitle => 'Your cart is empty';

  @override
  String get cartEmptySubtitle => 'Add items from the catalog or from your favorites.';

  @override
  String get cartFromFavorites => 'From favorites';

  @override
  String get cartPromoCode => 'Promo code';

  @override
  String get cartPromoHint => 'Enter promo code';

  @override
  String get cartPromoApply => 'Apply';

  @override
  String cartProductsCount(Object count) {
    return 'Items, $count pcs';
  }

  @override
  String cartDiscountLabel(Object code) {
    return 'Discount ($code)';
  }

  @override
  String get cartDelivery => 'Delivery';

  @override
  String get cartDeliveryNextStep => 'calculated at checkout';

  @override
  String get cartTotal => 'Total';

  @override
  String cartCheckout(Object amount, Object currency) {
    return 'Checkout · $amount $currency';
  }

  @override
  String get checkoutTitle => 'CHECKOUT';

  @override
  String get checkoutDeliveryMethod => 'Delivery method';

  @override
  String get checkoutCourier => 'Courier';

  @override
  String get checkoutPickup => 'Pickup';

  @override
  String get checkoutDeliveryAddress => 'Delivery address';

  @override
  String get checkoutPickupAddress => 'Pickup point';

  @override
  String get checkoutAddressHint => 'City, street, building, apt';

  @override
  String get checkoutWhenToDeliver => 'Delivery time';

  @override
  String get checkoutWhenToPickup => 'Pickup time';

  @override
  String get checkoutRecipient => 'Recipient';

  @override
  String get checkoutRecipientNameHint => 'Full name';

  @override
  String get checkoutRecipientPhoneHint => '+7 700 000 00 00';

  @override
  String get checkoutPayment => 'Payment';

  @override
  String get checkoutPayButton => 'Pay';

  @override
  String get checkoutSave => 'Save';

  @override
  String get orderSuccessTitle => 'ORDER';

  @override
  String get orderSuccessHeading => 'Thank you!\nOrder placed';

  @override
  String orderSuccessMeta(Object amount, Object count, Object currency, Object number) {
    return 'Order #$number · $count items · $amount $currency';
  }

  @override
  String orderSuccessCourierDelivery(Object slot) {
    return 'Courier will deliver $slot';
  }

  @override
  String orderSuccessPickupReady(Object slot) {
    return 'Pickup: $slot';
  }

  @override
  String get orderSuccessTrackOrder => 'Track order';

  @override
  String get checkoutAddDeliveryAddress => 'Add delivery address';

  @override
  String get checkoutTimeAfterAddress => 'Time slots will appear after choosing an address';

  @override
  String get checkoutAddRecipient => 'Add recipient';

  @override
  String get checkoutSelectPayment => 'Choose payment method';

  @override
  String get checkoutMissingAll => 'Add address, recipient, and payment';

  @override
  String get checkoutMissingAddress => 'address';

  @override
  String get checkoutMissingRecipient => 'recipient';

  @override
  String get checkoutMissingPayment => 'payment';

  @override
  String checkoutMissingPrefix(Object items) {
    return 'Add $items';
  }

  @override
  String get addressPageTitle => 'ADDRESS';

  @override
  String addressChangeOnMap(Object city) {
    return '$city · change on map';
  }

  @override
  String get addressCityLabel => 'City';

  @override
  String get addressStreetLabel => 'Street, building';

  @override
  String get addressApartment => 'Apartment';

  @override
  String get addressEntrance => 'Entrance';

  @override
  String get addressFloor => 'Floor';

  @override
  String get addressIntercom => 'Intercom';

  @override
  String get addressIntercomHint => 'Code or number';

  @override
  String get addressCourierComment => 'Courier comment';

  @override
  String get addressCourierCommentHint => 'E.g. call an hour before';

  @override
  String get addressLabelTitle => 'Label address';

  @override
  String get addressLabelHome => 'Home';

  @override
  String get addressLabelWork => 'Work';

  @override
  String get addressLabelOther => 'Other';

  @override
  String get addressSaveButton => 'Save address';

  @override
  String get myAddressesTitle => 'MY ADDRESSES';

  @override
  String get myAddressesNewTitle => 'New address';

  @override
  String get myAddressesNewSubtitle => 'Find on map or enter manually';

  @override
  String get myAddressesDeliverHere => 'Deliver here';

  @override
  String get recipientPageTitle => 'RECIPIENT';

  @override
  String get recipientFirstName => 'First name';

  @override
  String get recipientLastName => 'Last name';

  @override
  String get recipientPhone => 'Phone';

  @override
  String get recipientIsSelf => 'I am the recipient';

  @override
  String get recipientCourierCallHint => 'The courier will call this number before delivery';

  @override
  String get paymentPageTitle => 'PAYMENT';

  @override
  String get paymentMyCards => 'My cards';

  @override
  String paymentCardPrimaryExpiry(Object expiry) {
    return 'Primary · exp $expiry';
  }

  @override
  String paymentCardExpiry(Object expiry) {
    return 'exp $expiry';
  }

  @override
  String get paymentAddCard => 'Add card';

  @override
  String get paymentOtherMethods => 'Other methods';

  @override
  String get paymentSecurityNote => 'Card data is stored by the payment provider, not the store';

  @override
  String get paymentDone => 'Done';

  @override
  String get paymentCardNumberLabel => 'Card number';

  @override
  String get paymentCardExpiryLabel => 'Expiry';

  @override
  String get paymentCardCvvLabel => 'CVV';

  @override
  String get newCardPageTitle => 'NEW CARD';

  @override
  String get paymentCardExpiryHint => 'MM/YY';

  @override
  String get paymentCardCvcLabel => 'CVC';

  @override
  String get newCardSaveForFuture => 'Save card for future purchases';

  @override
  String get newCardEncryptedNote => 'Data is transmitted in encrypted form';

  @override
  String get paymentPrimaryCard => 'Primary card';

  @override
  String get paymentFailedTitle => 'Payment failed';

  @override
  String paymentFailedCardMessage(Object card) {
    return 'The bank declined payment on card $card.\nNo funds were charged, your order is saved.';
  }

  @override
  String get paymentFailedGenericMessage =>
      'Payment could not be processed.\nNo funds were charged, your order is saved.';

  @override
  String get paymentFailedPayAnotherCard => 'Pay with another card';

  @override
  String get paymentFailedTryAgain => 'Try again';

  @override
  String get selectionTitle => 'SELECTION';

  @override
  String get selectionAiTryOnBadge => 'AI try-on';

  @override
  String get selectionOnboardingTitle => 'Try everything on';

  @override
  String get selectionOnboardingSubtitle =>
      'A selfie and full-length photo — and any Elemento78 piece on you, just like a fitting room.';

  @override
  String get selectionCreateLook => 'Create my look';

  @override
  String get selectionTryOnModel => 'No photo yet — try on model';

  @override
  String get selectionPhotoPrivacy => 'Photo is visible only to you';

  @override
  String get selectionCreatingLook => 'Creating your look...';

  @override
  String get selectionTryingOn => 'Trying on...';

  @override
  String get selectionOnModelBadge => 'On model';

  @override
  String selectionAddToCartWithSize(Object size) {
    return 'Add · $size';
  }

  @override
  String selectionInCartWithSize(Object size) {
    return 'In cart · $size';
  }

  @override
  String selectionSizeByPhoto(Object size) {
    return 'Your photo size — $size';
  }

  @override
  String get selectionTryOtherItems => 'Try other items';

  @override
  String get selectionFromCatalog => 'From\ncatalog';

  @override
  String selectionAddedToast(Object size, Object title) {
    return 'Added to cart · $title, $size';
  }

  @override
  String get photoshootWatchVideo => 'Watch behind-the-scenes film';

  @override
  String get photoshootInThisShoot => 'Featured pieces';

  @override
  String videoItemsInClip(Object count) {
    return '$count items in video';
  }

  @override
  String get lookbookTitle => 'LOOKBOOK';

  @override
  String get lookbookBuyLook => 'Shop the look';

  @override
  String get lookbookTryAi => 'Try on with AI';
}
