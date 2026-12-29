import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_kk.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'translations/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('kk'), Locale('ru')];

  /// No description provided for @navCatalog.
  ///
  /// In en, this message translates to:
  /// **'Catalog'**
  String get navCatalog;

  /// No description provided for @navSelection.
  ///
  /// In en, this message translates to:
  /// **'Selection'**
  String get navSelection;

  /// No description provided for @navFavorite.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get navFavorite;

  /// No description provided for @navCart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get navCart;

  /// No description provided for @homePhotoshoots.
  ///
  /// In en, this message translates to:
  /// **'Photoshoots'**
  String get homePhotoshoots;

  /// No description provided for @homeAllShoots.
  ///
  /// In en, this message translates to:
  /// **'All shoots'**
  String get homeAllShoots;

  /// No description provided for @homeNewArrivals.
  ///
  /// In en, this message translates to:
  /// **'New this week'**
  String get homeNewArrivals;

  /// No description provided for @homeViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get homeViewAll;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Dress, jacket, cashmere...'**
  String get searchHint;

  /// No description provided for @searchRecentQueries.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get searchRecentQueries;

  /// No description provided for @searchClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get searchClear;

  /// No description provided for @searchRecentlyViewed.
  ///
  /// In en, this message translates to:
  /// **'Recently viewed'**
  String get searchRecentlyViewed;

  /// No description provided for @searchEmptyResults.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get searchEmptyResults;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'PROFILE'**
  String get profileTitle;

  /// No description provided for @profileGreetingMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get profileGreetingMorning;

  /// No description provided for @profileGreetingAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get profileGreetingAfternoon;

  /// No description provided for @profileGreetingEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get profileGreetingEvening;

  /// No description provided for @profileBonusesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'bonuses · {amount} {currency} to next tier'**
  String profileBonusesSubtitle(Object amount, Object currency);

  /// No description provided for @profileMyOrders.
  ///
  /// In en, this message translates to:
  /// **'My orders'**
  String get profileMyOrders;

  /// No description provided for @profileAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get profileAll;

  /// No description provided for @profilePersonalStylist.
  ///
  /// In en, this message translates to:
  /// **'Personal stylist'**
  String get profilePersonalStylist;

  /// No description provided for @profileOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get profileOnline;

  /// No description provided for @profileOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get profileOffline;

  /// No description provided for @profileBoutiqueFitting.
  ///
  /// In en, this message translates to:
  /// **'Book a boutique fitting'**
  String get profileBoutiqueFitting;

  /// No description provided for @profileBonusesEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'bonuses · first ones arrive after purchase'**
  String get profileBonusesEmptySubtitle;

  /// No description provided for @profileOrdersEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your orders will appear here'**
  String get profileOrdersEmptyTitle;

  /// No description provided for @profileGoToCatalog.
  ///
  /// In en, this message translates to:
  /// **'Go to catalog'**
  String get profileGoToCatalog;

  /// No description provided for @profileAddressesAndPayment.
  ///
  /// In en, this message translates to:
  /// **'Addresses & payment'**
  String get profileAddressesAndPayment;

  /// No description provided for @profileReturns.
  ///
  /// In en, this message translates to:
  /// **'Returns'**
  String get profileReturns;

  /// No description provided for @profileGuestTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your profile'**
  String get profileGuestTitle;

  /// No description provided for @profileGuestSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Orders, Elemento Club bonuses, and favorites at your fingertips.'**
  String get profileGuestSubtitle;

  /// No description provided for @profileGuestSignInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in or register'**
  String get profileGuestSignInButton;

  /// No description provided for @profileDeliveryAndReturns.
  ///
  /// In en, this message translates to:
  /// **'Delivery & returns'**
  String get profileDeliveryAndReturns;

  /// No description provided for @profileContactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get profileContactUs;

  /// No description provided for @ordersPageTitle.
  ///
  /// In en, this message translates to:
  /// **'MY ORDERS'**
  String get ordersPageTitle;

  /// No description provided for @ordersTabActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get ordersTabActive;

  /// No description provided for @ordersTabCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get ordersTabCompleted;

  /// No description provided for @ordersNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Order #{number}'**
  String ordersNumberLabel(Object number);

  /// No description provided for @ordersDetailHeader.
  ///
  /// In en, this message translates to:
  /// **'ORDER #{number}'**
  String ordersDetailHeader(Object number);

  /// No description provided for @ordersRatePurchase.
  ///
  /// In en, this message translates to:
  /// **'Rate purchase'**
  String get ordersRatePurchase;

  /// No description provided for @ordersEmptyActiveTitle.
  ///
  /// In en, this message translates to:
  /// **'No active orders'**
  String get ordersEmptyActiveTitle;

  /// No description provided for @ordersEmptyActiveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Once you place an order, you\'ll be able to track your parcel here.'**
  String get ordersEmptyActiveSubtitle;

  /// No description provided for @ordersEmptyCompletedTitle.
  ///
  /// In en, this message translates to:
  /// **'No completed orders'**
  String get ordersEmptyCompletedTitle;

  /// No description provided for @ordersEmptyCompletedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Delivered and cancelled orders will appear here.'**
  String get ordersEmptyCompletedSubtitle;

  /// No description provided for @ordersDeliveryCourier.
  ///
  /// In en, this message translates to:
  /// **'Courier delivery'**
  String get ordersDeliveryCourier;

  /// No description provided for @ordersDeliveryPickup.
  ///
  /// In en, this message translates to:
  /// **'Boutique pickup'**
  String get ordersDeliveryPickup;

  /// No description provided for @ordersRecipientLabel.
  ///
  /// In en, this message translates to:
  /// **'Recipient: {name}'**
  String ordersRecipientLabel(Object name);

  /// No description provided for @ordersSummaryItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get ordersSummaryItems;

  /// No description provided for @ordersSummaryDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get ordersSummaryDelivery;

  /// No description provided for @ordersSummaryDeliveryFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get ordersSummaryDeliveryFree;

  /// No description provided for @ordersSummaryPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get ordersSummaryPayment;

  /// No description provided for @ordersSummaryPaymentCard.
  ///
  /// In en, this message translates to:
  /// **'Card ···· {last4}'**
  String ordersSummaryPaymentCard(Object last4);

  /// No description provided for @ordersSummaryTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get ordersSummaryTotal;

  /// No description provided for @ordersElectronicReceipt.
  ///
  /// In en, this message translates to:
  /// **'Electronic receipt'**
  String get ordersElectronicReceipt;

  /// No description provided for @ordersActionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get ordersActionCancel;

  /// No description provided for @ordersCancelDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel order #{number}?'**
  String ordersCancelDialogTitle(String number);

  /// No description provided for @ordersCancelDialogTitlePlain.
  ///
  /// In en, this message translates to:
  /// **'Cancel order?'**
  String get ordersCancelDialogTitlePlain;

  /// No description provided for @ordersCancelDialogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'This action cannot be undone. If you change your mind, you will need to place a new order.'**
  String get ordersCancelDialogSubtitle;

  /// No description provided for @ordersCancelDialogConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel order'**
  String get ordersCancelDialogConfirm;

  /// No description provided for @ordersCancelDialogKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep order'**
  String get ordersCancelDialogKeep;

  /// No description provided for @ordersActionContact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get ordersActionContact;

  /// No description provided for @ordersActionReturn.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get ordersActionReturn;

  /// No description provided for @ordersActionRate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get ordersActionRate;

  /// No description provided for @returnHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'RETURN'**
  String get returnHeaderTitle;

  /// No description provided for @returnsPageTitle.
  ///
  /// In en, this message translates to:
  /// **'RETURNS'**
  String get returnsPageTitle;

  /// No description provided for @returnWhatTitle.
  ///
  /// In en, this message translates to:
  /// **'What to return?'**
  String get returnWhatTitle;

  /// No description provided for @returnUntilSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Returnable until {date}'**
  String returnUntilSubtitle(Object date);

  /// No description provided for @returnReasonTitle.
  ///
  /// In en, this message translates to:
  /// **'Why are you returning?'**
  String get returnReasonTitle;

  /// No description provided for @returnReasonSize.
  ///
  /// In en, this message translates to:
  /// **'Wrong size'**
  String get returnReasonSize;

  /// No description provided for @returnReasonStyleOrColor.
  ///
  /// In en, this message translates to:
  /// **'Style or color didn\'t suit'**
  String get returnReasonStyleOrColor;

  /// No description provided for @returnReasonDefect.
  ///
  /// In en, this message translates to:
  /// **'Item has a defect'**
  String get returnReasonDefect;

  /// No description provided for @returnReasonDefectHint.
  ///
  /// In en, this message translates to:
  /// **'We\'ll ask for a photo'**
  String get returnReasonDefectHint;

  /// No description provided for @returnReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other reason'**
  String get returnReasonOther;

  /// No description provided for @returnHandoffTitle.
  ///
  /// In en, this message translates to:
  /// **'How to hand over'**
  String get returnHandoffTitle;

  /// No description provided for @returnHandoffCourier.
  ///
  /// In en, this message translates to:
  /// **'Courier pickup'**
  String get returnHandoffCourier;

  /// No description provided for @returnHandoffBoutique.
  ///
  /// In en, this message translates to:
  /// **'Bring to boutique'**
  String get returnHandoffBoutique;

  /// No description provided for @returnBoutiqueAddress.
  ///
  /// In en, this message translates to:
  /// **'Almaty, Dostyk Ave 134 · Elemento78 Boutique'**
  String get returnBoutiqueAddress;

  /// No description provided for @returnSubmitButton.
  ///
  /// In en, this message translates to:
  /// **'Submit return'**
  String get returnSubmitButton;

  /// No description provided for @returnSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Return submitted'**
  String get returnSuccessTitle;

  /// No description provided for @returnSuccessCourierSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Courier will arrive {slot}. We\'ll refund {amount} {currency} to your card within {period} after inspection.'**
  String returnSuccessCourierSubtitle(Object amount, Object currency, Object period, Object slot);

  /// No description provided for @returnSuccessBoutiqueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll be waiting at the boutique. We\'ll refund {amount} {currency} to your card within {period} after inspection.'**
  String returnSuccessBoutiqueSubtitle(Object amount, Object currency, Object period);

  /// No description provided for @returnSuccessSlotDefault.
  ///
  /// In en, this message translates to:
  /// **'tomorrow, 10–14'**
  String get returnSuccessSlotDefault;

  /// No description provided for @returnSuccessPeriodDefault.
  ///
  /// In en, this message translates to:
  /// **'3–5 days'**
  String get returnSuccessPeriodDefault;

  /// No description provided for @returnsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No returns'**
  String get returnsEmptyTitle;

  /// No description provided for @returnsEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can request a return from a delivered order\'s details.'**
  String get returnsEmptySubtitle;

  /// No description provided for @reviewHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'REVIEW'**
  String get reviewHeaderTitle;

  /// No description provided for @reviewQuestionTitle.
  ///
  /// In en, this message translates to:
  /// **'How do you like it?'**
  String get reviewQuestionTitle;

  /// No description provided for @reviewFitTitle.
  ///
  /// In en, this message translates to:
  /// **'How did the size fit'**
  String get reviewFitTitle;

  /// No description provided for @reviewFitSmall.
  ///
  /// In en, this message translates to:
  /// **'Runs small'**
  String get reviewFitSmall;

  /// No description provided for @reviewFitTrue.
  ///
  /// In en, this message translates to:
  /// **'True to size'**
  String get reviewFitTrue;

  /// No description provided for @reviewFitLarge.
  ///
  /// In en, this message translates to:
  /// **'Runs large'**
  String get reviewFitLarge;

  /// No description provided for @reviewCommentLabel.
  ///
  /// In en, this message translates to:
  /// **'Review, optional'**
  String get reviewCommentLabel;

  /// No description provided for @reviewCommentHint.
  ///
  /// In en, this message translates to:
  /// **'Tell us about the fabric and fit'**
  String get reviewCommentHint;

  /// No description provided for @reviewAddPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add photo'**
  String get reviewAddPhoto;

  /// No description provided for @reviewSubmitButton.
  ///
  /// In en, this message translates to:
  /// **'Submit review'**
  String get reviewSubmitButton;

  /// No description provided for @reviewSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Thank you for your review'**
  String get reviewSuccessTitle;

  /// No description provided for @reviewSuccessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll publish it after moderation. It will help others choose their size.'**
  String get reviewSuccessSubtitle;

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @clubHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'ELEMENTO CLUB'**
  String get clubHeaderTitle;

  /// No description provided for @clubRemainingSpend.
  ///
  /// In en, this message translates to:
  /// **'Spend {amount} {currency} more'**
  String clubRemainingSpend(Object amount, Object currency);

  /// No description provided for @clubPrivilegesTitle.
  ///
  /// In en, this message translates to:
  /// **'Your privileges'**
  String get clubPrivilegesTitle;

  /// No description provided for @clubPrivilegeCashback.
  ///
  /// In en, this message translates to:
  /// **'{percent}% cashback in bonuses'**
  String clubPrivilegeCashback(Object percent);

  /// No description provided for @clubPrivilegeEarlySale.
  ///
  /// In en, this message translates to:
  /// **'Early access to sales'**
  String get clubPrivilegeEarlySale;

  /// No description provided for @clubBonusHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Bonus history'**
  String get clubBonusHistoryTitle;

  /// No description provided for @clubBonusHistoryHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'BONUS HISTORY'**
  String get clubBonusHistoryHeaderTitle;

  /// No description provided for @clubTiersTitle.
  ///
  /// In en, this message translates to:
  /// **'Club tiers'**
  String get clubTiersTitle;

  /// No description provided for @clubTiersHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'CLUB TIERS'**
  String get clubTiersHeaderTitle;

  /// No description provided for @clubTiersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your tier depends on your total purchases over {period}.'**
  String clubTiersSubtitle(Object period);

  /// No description provided for @clubTiersDefaultPeriod.
  ///
  /// In en, this message translates to:
  /// **'a year'**
  String get clubTiersDefaultPeriod;

  /// No description provided for @clubYourTierBadge.
  ///
  /// In en, this message translates to:
  /// **'Your tier'**
  String get clubYourTierBadge;

  /// No description provided for @clubBonusesExpiring.
  ///
  /// In en, this message translates to:
  /// **'{amount} expire on {date}'**
  String clubBonusesExpiring(Object amount, Object date);

  /// No description provided for @clubHistoryEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No bonuses yet'**
  String get clubHistoryEmptyTitle;

  /// No description provided for @clubHistoryEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll credit them after your first purchase. You can use them to pay for part of your next order.'**
  String get clubHistoryEmptySubtitle;

  /// No description provided for @profileMyDataTitle.
  ///
  /// In en, this message translates to:
  /// **'MY DATA'**
  String get profileMyDataTitle;

  /// No description provided for @profileChangePhoneAction.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get profileChangePhoneAction;

  /// No description provided for @profilePhoneLoginHint.
  ///
  /// In en, this message translates to:
  /// **'You use this number to sign in'**
  String get profilePhoneLoginHint;

  /// No description provided for @profileEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'E-mail'**
  String get profileEmailLabel;

  /// No description provided for @profileEmailErrorInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a full email address, e.g. name@mail.kz'**
  String get profileEmailErrorInvalid;

  /// No description provided for @profileBirthdayLabel.
  ///
  /// In en, this message translates to:
  /// **'Date of birth'**
  String get profileBirthdayLabel;

  /// No description provided for @profileBirthdayHint.
  ///
  /// In en, this message translates to:
  /// **'DD.MM.YYYY'**
  String get profileBirthdayHint;

  /// No description provided for @profileBirthdayBonusHint.
  ///
  /// In en, this message translates to:
  /// **'We\'ll send birthday bonuses'**
  String get profileBirthdayBonusHint;

  /// No description provided for @profileDataSaved.
  ///
  /// In en, this message translates to:
  /// **'Changes saved'**
  String get profileDataSaved;

  /// No description provided for @profileNewPhoneTitle.
  ///
  /// In en, this message translates to:
  /// **'NEW NUMBER'**
  String get profileNewPhoneTitle;

  /// No description provided for @profileNewPhoneHeading.
  ///
  /// In en, this message translates to:
  /// **'Enter a new number'**
  String get profileNewPhoneHeading;

  /// No description provided for @profileNewPhoneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We\'ll send an SMS code to it. Your orders and bonuses will be kept.'**
  String get profileNewPhoneSubtitle;

  /// No description provided for @profileGetCode.
  ///
  /// In en, this message translates to:
  /// **'Get code'**
  String get profileGetCode;

  /// No description provided for @profileAddressesHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'ADDRESSES'**
  String get profileAddressesHeaderTitle;

  /// No description provided for @profileAddressesEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No addresses yet'**
  String get profileAddressesEmptyTitle;

  /// No description provided for @profileAddressesEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add an address and it will be prefilled at checkout.'**
  String get profileAddressesEmptySubtitle;

  /// No description provided for @profileAddAddressButton.
  ///
  /// In en, this message translates to:
  /// **'Add address'**
  String get profileAddAddressButton;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'SETTINGS'**
  String get settingsTitle;

  /// No description provided for @settingsSectionApp.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get settingsSectionApp;

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @settingsCountryAndCurrency.
  ///
  /// In en, this message translates to:
  /// **'Country & currency'**
  String get settingsCountryAndCurrency;

  /// No description provided for @settingsCountryKazakhstan.
  ///
  /// In en, this message translates to:
  /// **'Kazakhstan, ₸'**
  String get settingsCountryKazakhstan;

  /// No description provided for @settingsDocuments.
  ///
  /// In en, this message translates to:
  /// **'Documents'**
  String get settingsDocuments;

  /// No description provided for @settingsSectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get settingsSectionAccount;

  /// No description provided for @settingsLogout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get settingsLogout;

  /// No description provided for @settingsDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get settingsDeleteAccount;

  /// No description provided for @settingsLanguageSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get settingsLanguageSheetTitle;

  /// No description provided for @settingsLogoutSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out of account?'**
  String get settingsLogoutSheetTitle;

  /// No description provided for @settingsLogoutSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your orders and bonuses will be saved. You\'ll need an SMS code to sign back in.'**
  String get settingsLogoutSheetSubtitle;

  /// No description provided for @settingsStayButton.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get settingsStayButton;

  /// No description provided for @deleteAccountHeaderTitle.
  ///
  /// In en, this message translates to:
  /// **'DELETE ACCOUNT'**
  String get deleteAccountHeaderTitle;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'What will be lost'**
  String get deleteAccountTitle;

  /// No description provided for @deleteAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You won\'t be able to restore your account.'**
  String get deleteAccountSubtitle;

  /// No description provided for @deleteAccountLoseBonuses.
  ///
  /// In en, this message translates to:
  /// **'{bonuses} bonuses and {tier} tier'**
  String deleteAccountLoseBonuses(Object bonuses, Object tier);

  /// No description provided for @deleteAccountLoseFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites and saved looks'**
  String get deleteAccountLoseFavorites;

  /// No description provided for @deleteAccountLoseOrders.
  ///
  /// In en, this message translates to:
  /// **'Order history in the app'**
  String get deleteAccountLoseOrders;

  /// No description provided for @deleteAccountLoseAddresses.
  ///
  /// In en, this message translates to:
  /// **'Addresses and cards'**
  String get deleteAccountLoseAddresses;

  /// No description provided for @deleteAccountConfirmCheckbox.
  ///
  /// In en, this message translates to:
  /// **'I understand my data will be deleted permanently'**
  String get deleteAccountConfirmCheckbox;

  /// No description provided for @saleTitle.
  ///
  /// In en, this message translates to:
  /// **'SALE'**
  String get saleTitle;

  /// No description provided for @saleEmptyResults.
  ///
  /// In en, this message translates to:
  /// **'No discounted items in this category yet'**
  String get saleEmptyResults;

  /// No description provided for @catalogTitle.
  ///
  /// In en, this message translates to:
  /// **'CATALOG'**
  String get catalogTitle;

  /// No description provided for @catalogItemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String catalogItemsCount(Object count);

  /// No description provided for @catalogEmptyCategory.
  ///
  /// In en, this message translates to:
  /// **'No items in this category yet'**
  String get catalogEmptyCategory;

  /// No description provided for @filterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filterTitle;

  /// No description provided for @filterSort.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get filterSort;

  /// No description provided for @filterSortRecommended.
  ///
  /// In en, this message translates to:
  /// **'Recommended'**
  String get filterSortRecommended;

  /// No description provided for @filterSortNewest.
  ///
  /// In en, this message translates to:
  /// **'New arrivals'**
  String get filterSortNewest;

  /// No description provided for @filterSortPriceAsc.
  ///
  /// In en, this message translates to:
  /// **'Price: low to high'**
  String get filterSortPriceAsc;

  /// No description provided for @filterSortPriceDesc.
  ///
  /// In en, this message translates to:
  /// **'Price: high to low'**
  String get filterSortPriceDesc;

  /// No description provided for @filterSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get filterSize;

  /// No description provided for @filterColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get filterColor;

  /// No description provided for @filterColorGrey.
  ///
  /// In en, this message translates to:
  /// **'Grey'**
  String get filterColorGrey;

  /// No description provided for @filterColorGraphite.
  ///
  /// In en, this message translates to:
  /// **'Graphite'**
  String get filterColorGraphite;

  /// No description provided for @filterColorChocolate.
  ///
  /// In en, this message translates to:
  /// **'Chocolate'**
  String get filterColorChocolate;

  /// No description provided for @filterColorMilk.
  ///
  /// In en, this message translates to:
  /// **'Cream'**
  String get filterColorMilk;

  /// No description provided for @filterColorBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get filterColorBlack;

  /// No description provided for @filterPrice.
  ///
  /// In en, this message translates to:
  /// **'Price, ₸'**
  String get filterPrice;

  /// No description provided for @filterPriceFrom.
  ///
  /// In en, this message translates to:
  /// **'from'**
  String get filterPriceFrom;

  /// No description provided for @filterPriceTo.
  ///
  /// In en, this message translates to:
  /// **'to'**
  String get filterPriceTo;

  /// No description provided for @filterLength.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get filterLength;

  /// No description provided for @filterLengthMini.
  ///
  /// In en, this message translates to:
  /// **'Mini'**
  String get filterLengthMini;

  /// No description provided for @filterLengthMidi.
  ///
  /// In en, this message translates to:
  /// **'Midi'**
  String get filterLengthMidi;

  /// No description provided for @filterLengthMaxi.
  ///
  /// In en, this message translates to:
  /// **'Maxi'**
  String get filterLengthMaxi;

  /// No description provided for @filterReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get filterReset;

  /// No description provided for @filterShowItems.
  ///
  /// In en, this message translates to:
  /// **'Show {count} items'**
  String filterShowItems(Object count);

  /// No description provided for @productColorLabel.
  ///
  /// In en, this message translates to:
  /// **'Color: {color}'**
  String productColorLabel(Object color);

  /// No description provided for @productSizeGuide.
  ///
  /// In en, this message translates to:
  /// **'Size guide'**
  String get productSizeGuide;

  /// No description provided for @productOutOfStockSize.
  ///
  /// In en, this message translates to:
  /// **'{size} out of stock'**
  String productOutOfStockSize(Object size);

  /// No description provided for @productAddToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get productAddToCart;

  /// No description provided for @productTryWithAi.
  ///
  /// In en, this message translates to:
  /// **'Try on with AI'**
  String get productTryWithAi;

  /// No description provided for @productDescription.
  ///
  /// In en, this message translates to:
  /// **'DESCRIPTION'**
  String get productDescription;

  /// No description provided for @productComposition.
  ///
  /// In en, this message translates to:
  /// **'COMPOSITION'**
  String get productComposition;

  /// No description provided for @productCare.
  ///
  /// In en, this message translates to:
  /// **'CARE'**
  String get productCare;

  /// No description provided for @productOnModel.
  ///
  /// In en, this message translates to:
  /// **'ON MODEL'**
  String get productOnModel;

  /// No description provided for @productDeliveryAndPayment.
  ///
  /// In en, this message translates to:
  /// **'Delivery & payment'**
  String get productDeliveryAndPayment;

  /// No description provided for @productReturnPolicy.
  ///
  /// In en, this message translates to:
  /// **'Returns'**
  String get productReturnPolicy;

  /// No description provided for @productSizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Size {size}'**
  String productSizeLabel(Object size);

  /// No description provided for @productInCartShort.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get productInCartShort;

  /// No description provided for @productAddedToCartTitle.
  ///
  /// In en, this message translates to:
  /// **'Added to cart'**
  String get productAddedToCartTitle;

  /// No description provided for @productContinueShopping.
  ///
  /// In en, this message translates to:
  /// **'Continue shopping'**
  String get productContinueShopping;

  /// No description provided for @productGoToCartWithCount.
  ///
  /// In en, this message translates to:
  /// **'To cart · {count}'**
  String productGoToCartWithCount(Object count);

  /// No description provided for @productWearWith.
  ///
  /// In en, this message translates to:
  /// **'Wear with'**
  String get productWearWith;

  /// No description provided for @favoriteTitle.
  ///
  /// In en, this message translates to:
  /// **'FAVORITES'**
  String get favoriteTitle;

  /// No description provided for @favoriteSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get favoriteSelect;

  /// No description provided for @favoriteCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get favoriteCancel;

  /// No description provided for @favoriteDeleteCount.
  ///
  /// In en, this message translates to:
  /// **'Delete ({count})'**
  String favoriteDeleteCount(Object count);

  /// No description provided for @favoriteTabItems.
  ///
  /// In en, this message translates to:
  /// **'Items · {count}'**
  String favoriteTabItems(Object count);

  /// No description provided for @favoriteTabLooks.
  ///
  /// In en, this message translates to:
  /// **'Looks · {count}'**
  String favoriteTabLooks(Object count);

  /// No description provided for @favoritePriceDropNotice.
  ///
  /// In en, this message translates to:
  /// **'Price dropped on {count} item'**
  String favoritePriceDropNotice(Object count);

  /// No description provided for @favoriteEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get favoriteEmptyTitle;

  /// No description provided for @favoriteEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on any photo — items and looks will be saved here.'**
  String get favoriteEmptySubtitle;

  /// No description provided for @favoriteGoToCatalog.
  ///
  /// In en, this message translates to:
  /// **'Go to catalog'**
  String get favoriteGoToCatalog;

  /// No description provided for @favoriteLooksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Looks you saved in AI try-on'**
  String get favoriteLooksSubtitle;

  /// No description provided for @favoriteAiLookBadge.
  ///
  /// In en, this message translates to:
  /// **'Your look · AI'**
  String get favoriteAiLookBadge;

  /// No description provided for @favoriteBuyLook.
  ///
  /// In en, this message translates to:
  /// **'Buy look'**
  String get favoriteBuyLook;

  /// No description provided for @favoriteChooseSize.
  ///
  /// In en, this message translates to:
  /// **'Choose size'**
  String get favoriteChooseSize;

  /// No description provided for @favoriteAddToCartWithSize.
  ///
  /// In en, this message translates to:
  /// **'Add to cart · {size}'**
  String favoriteAddToCartWithSize(Object size);

  /// No description provided for @cartTitle.
  ///
  /// In en, this message translates to:
  /// **'CART'**
  String get cartTitle;

  /// No description provided for @cartItemsBadge.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String cartItemsBadge(Object count);

  /// No description provided for @cartEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get cartEmptyTitle;

  /// No description provided for @cartEmptySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add items from the catalog or from your favorites.'**
  String get cartEmptySubtitle;

  /// No description provided for @cartFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'From favorites'**
  String get cartFromFavorites;

  /// No description provided for @cartPromoCode.
  ///
  /// In en, this message translates to:
  /// **'Promo code'**
  String get cartPromoCode;

  /// No description provided for @cartPromoHint.
  ///
  /// In en, this message translates to:
  /// **'Enter promo code'**
  String get cartPromoHint;

  /// No description provided for @cartPromoApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get cartPromoApply;

  /// No description provided for @cartProductsCount.
  ///
  /// In en, this message translates to:
  /// **'Items, {count} pcs'**
  String cartProductsCount(Object count);

  /// No description provided for @cartDiscountLabel.
  ///
  /// In en, this message translates to:
  /// **'Discount ({code})'**
  String cartDiscountLabel(Object code);

  /// No description provided for @cartDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get cartDelivery;

  /// No description provided for @cartDeliveryNextStep.
  ///
  /// In en, this message translates to:
  /// **'calculated at checkout'**
  String get cartDeliveryNextStep;

  /// No description provided for @cartTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get cartTotal;

  /// No description provided for @cartCheckout.
  ///
  /// In en, this message translates to:
  /// **'Checkout · {amount} {currency}'**
  String cartCheckout(Object amount, Object currency);

  /// No description provided for @checkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'CHECKOUT'**
  String get checkoutTitle;

  /// No description provided for @checkoutDeliveryMethod.
  ///
  /// In en, this message translates to:
  /// **'Delivery method'**
  String get checkoutDeliveryMethod;

  /// No description provided for @checkoutCourier.
  ///
  /// In en, this message translates to:
  /// **'Courier'**
  String get checkoutCourier;

  /// No description provided for @checkoutPickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get checkoutPickup;

  /// No description provided for @checkoutDeliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get checkoutDeliveryAddress;

  /// No description provided for @checkoutPickupAddress.
  ///
  /// In en, this message translates to:
  /// **'Pickup point'**
  String get checkoutPickupAddress;

  /// No description provided for @checkoutAddressHint.
  ///
  /// In en, this message translates to:
  /// **'City, street, building, apt'**
  String get checkoutAddressHint;

  /// No description provided for @checkoutWhenToDeliver.
  ///
  /// In en, this message translates to:
  /// **'Delivery time'**
  String get checkoutWhenToDeliver;

  /// No description provided for @checkoutWhenToPickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup time'**
  String get checkoutWhenToPickup;

  /// No description provided for @checkoutRecipient.
  ///
  /// In en, this message translates to:
  /// **'Recipient'**
  String get checkoutRecipient;

  /// No description provided for @checkoutRecipientNameHint.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get checkoutRecipientNameHint;

  /// No description provided for @checkoutRecipientPhoneHint.
  ///
  /// In en, this message translates to:
  /// **'+7 700 000 00 00'**
  String get checkoutRecipientPhoneHint;

  /// No description provided for @checkoutPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get checkoutPayment;

  /// No description provided for @checkoutPayButton.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get checkoutPayButton;

  /// No description provided for @checkoutSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get checkoutSave;

  /// No description provided for @orderSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'ORDER'**
  String get orderSuccessTitle;

  /// No description provided for @orderSuccessHeading.
  ///
  /// In en, this message translates to:
  /// **'Thank you!\nOrder placed'**
  String get orderSuccessHeading;

  /// No description provided for @orderSuccessMeta.
  ///
  /// In en, this message translates to:
  /// **'Order #{number} · {count} items · {amount} {currency}'**
  String orderSuccessMeta(Object amount, Object count, Object currency, Object number);

  /// No description provided for @orderSuccessCourierDelivery.
  ///
  /// In en, this message translates to:
  /// **'Courier will deliver {slot}'**
  String orderSuccessCourierDelivery(Object slot);

  /// No description provided for @orderSuccessPickupReady.
  ///
  /// In en, this message translates to:
  /// **'Pickup: {slot}'**
  String orderSuccessPickupReady(Object slot);

  /// No description provided for @orderSuccessTrackOrder.
  ///
  /// In en, this message translates to:
  /// **'Track order'**
  String get orderSuccessTrackOrder;

  /// No description provided for @checkoutAddDeliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Add delivery address'**
  String get checkoutAddDeliveryAddress;

  /// No description provided for @checkoutTimeAfterAddress.
  ///
  /// In en, this message translates to:
  /// **'Time slots will appear after choosing an address'**
  String get checkoutTimeAfterAddress;

  /// No description provided for @checkoutAddRecipient.
  ///
  /// In en, this message translates to:
  /// **'Add recipient'**
  String get checkoutAddRecipient;

  /// No description provided for @checkoutSelectPayment.
  ///
  /// In en, this message translates to:
  /// **'Choose payment method'**
  String get checkoutSelectPayment;

  /// No description provided for @checkoutMissingAll.
  ///
  /// In en, this message translates to:
  /// **'Add address, recipient, and payment'**
  String get checkoutMissingAll;

  /// No description provided for @checkoutMissingAddress.
  ///
  /// In en, this message translates to:
  /// **'address'**
  String get checkoutMissingAddress;

  /// No description provided for @checkoutMissingRecipient.
  ///
  /// In en, this message translates to:
  /// **'recipient'**
  String get checkoutMissingRecipient;

  /// No description provided for @checkoutMissingPayment.
  ///
  /// In en, this message translates to:
  /// **'payment'**
  String get checkoutMissingPayment;

  /// No description provided for @checkoutMissingPrefix.
  ///
  /// In en, this message translates to:
  /// **'Add {items}'**
  String checkoutMissingPrefix(Object items);

  /// No description provided for @addressPageTitle.
  ///
  /// In en, this message translates to:
  /// **'ADDRESS'**
  String get addressPageTitle;

  /// No description provided for @addressChangeOnMap.
  ///
  /// In en, this message translates to:
  /// **'{city} · change on map'**
  String addressChangeOnMap(Object city);

  /// No description provided for @addressCityLabel.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get addressCityLabel;

  /// No description provided for @addressStreetLabel.
  ///
  /// In en, this message translates to:
  /// **'Street, building'**
  String get addressStreetLabel;

  /// No description provided for @addressApartment.
  ///
  /// In en, this message translates to:
  /// **'Apartment'**
  String get addressApartment;

  /// No description provided for @addressEntrance.
  ///
  /// In en, this message translates to:
  /// **'Entrance'**
  String get addressEntrance;

  /// No description provided for @addressFloor.
  ///
  /// In en, this message translates to:
  /// **'Floor'**
  String get addressFloor;

  /// No description provided for @addressIntercom.
  ///
  /// In en, this message translates to:
  /// **'Intercom'**
  String get addressIntercom;

  /// No description provided for @addressIntercomHint.
  ///
  /// In en, this message translates to:
  /// **'Code or number'**
  String get addressIntercomHint;

  /// No description provided for @addressCourierComment.
  ///
  /// In en, this message translates to:
  /// **'Courier comment'**
  String get addressCourierComment;

  /// No description provided for @addressCourierCommentHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. call an hour before'**
  String get addressCourierCommentHint;

  /// No description provided for @addressLabelTitle.
  ///
  /// In en, this message translates to:
  /// **'Label address'**
  String get addressLabelTitle;

  /// No description provided for @addressLabelHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get addressLabelHome;

  /// No description provided for @addressLabelWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get addressLabelWork;

  /// No description provided for @addressLabelOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get addressLabelOther;

  /// No description provided for @addressSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save address'**
  String get addressSaveButton;

  /// No description provided for @myAddressesTitle.
  ///
  /// In en, this message translates to:
  /// **'MY ADDRESSES'**
  String get myAddressesTitle;

  /// No description provided for @myAddressesNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New address'**
  String get myAddressesNewTitle;

  /// No description provided for @myAddressesNewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Find on map or enter manually'**
  String get myAddressesNewSubtitle;

  /// No description provided for @myAddressesDeliverHere.
  ///
  /// In en, this message translates to:
  /// **'Deliver here'**
  String get myAddressesDeliverHere;

  /// No description provided for @recipientPageTitle.
  ///
  /// In en, this message translates to:
  /// **'RECIPIENT'**
  String get recipientPageTitle;

  /// No description provided for @recipientFirstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get recipientFirstName;

  /// No description provided for @recipientLastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get recipientLastName;

  /// No description provided for @recipientPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get recipientPhone;

  /// No description provided for @recipientIsSelf.
  ///
  /// In en, this message translates to:
  /// **'I am the recipient'**
  String get recipientIsSelf;

  /// No description provided for @recipientCourierCallHint.
  ///
  /// In en, this message translates to:
  /// **'The courier will call this number before delivery'**
  String get recipientCourierCallHint;

  /// No description provided for @paymentPageTitle.
  ///
  /// In en, this message translates to:
  /// **'PAYMENT'**
  String get paymentPageTitle;

  /// No description provided for @paymentMyCards.
  ///
  /// In en, this message translates to:
  /// **'My cards'**
  String get paymentMyCards;

  /// No description provided for @paymentCardPrimaryExpiry.
  ///
  /// In en, this message translates to:
  /// **'Primary · exp {expiry}'**
  String paymentCardPrimaryExpiry(Object expiry);

  /// No description provided for @paymentCardExpiry.
  ///
  /// In en, this message translates to:
  /// **'exp {expiry}'**
  String paymentCardExpiry(Object expiry);

  /// No description provided for @paymentAddCard.
  ///
  /// In en, this message translates to:
  /// **'Add card'**
  String get paymentAddCard;

  /// No description provided for @paymentOtherMethods.
  ///
  /// In en, this message translates to:
  /// **'Other methods'**
  String get paymentOtherMethods;

  /// No description provided for @paymentSecurityNote.
  ///
  /// In en, this message translates to:
  /// **'Card data is stored by the payment provider, not the store'**
  String get paymentSecurityNote;

  /// No description provided for @paymentDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get paymentDone;

  /// No description provided for @paymentCardNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Card number'**
  String get paymentCardNumberLabel;

  /// No description provided for @paymentCardExpiryLabel.
  ///
  /// In en, this message translates to:
  /// **'Expiry'**
  String get paymentCardExpiryLabel;

  /// No description provided for @paymentCardCvvLabel.
  ///
  /// In en, this message translates to:
  /// **'CVV'**
  String get paymentCardCvvLabel;

  /// No description provided for @newCardPageTitle.
  ///
  /// In en, this message translates to:
  /// **'NEW CARD'**
  String get newCardPageTitle;

  /// No description provided for @paymentCardExpiryHint.
  ///
  /// In en, this message translates to:
  /// **'MM/YY'**
  String get paymentCardExpiryHint;

  /// No description provided for @paymentCardCvcLabel.
  ///
  /// In en, this message translates to:
  /// **'CVC'**
  String get paymentCardCvcLabel;

  /// No description provided for @newCardSaveForFuture.
  ///
  /// In en, this message translates to:
  /// **'Save card for future purchases'**
  String get newCardSaveForFuture;

  /// No description provided for @newCardEncryptedNote.
  ///
  /// In en, this message translates to:
  /// **'Data is transmitted in encrypted form'**
  String get newCardEncryptedNote;

  /// No description provided for @paymentPrimaryCard.
  ///
  /// In en, this message translates to:
  /// **'Primary card'**
  String get paymentPrimaryCard;

  /// No description provided for @paymentFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get paymentFailedTitle;

  /// No description provided for @paymentFailedCardMessage.
  ///
  /// In en, this message translates to:
  /// **'The bank declined payment on card {card}.\nNo funds were charged, your order is saved.'**
  String paymentFailedCardMessage(Object card);

  /// No description provided for @paymentFailedGenericMessage.
  ///
  /// In en, this message translates to:
  /// **'Payment could not be processed.\nNo funds were charged, your order is saved.'**
  String get paymentFailedGenericMessage;

  /// No description provided for @paymentFailedPayAnotherCard.
  ///
  /// In en, this message translates to:
  /// **'Pay with another card'**
  String get paymentFailedPayAnotherCard;

  /// No description provided for @paymentFailedTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get paymentFailedTryAgain;

  /// No description provided for @selectionTitle.
  ///
  /// In en, this message translates to:
  /// **'SELECTION'**
  String get selectionTitle;

  /// No description provided for @selectionAiTryOnBadge.
  ///
  /// In en, this message translates to:
  /// **'AI try-on'**
  String get selectionAiTryOnBadge;

  /// No description provided for @selectionOnboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Try everything on'**
  String get selectionOnboardingTitle;

  /// No description provided for @selectionOnboardingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A selfie and full-length photo — and any Elemento78 piece on you, just like a fitting room.'**
  String get selectionOnboardingSubtitle;

  /// No description provided for @selectionCreateLook.
  ///
  /// In en, this message translates to:
  /// **'Create my look'**
  String get selectionCreateLook;

  /// No description provided for @selectionTryOnModel.
  ///
  /// In en, this message translates to:
  /// **'No photo yet — try on model'**
  String get selectionTryOnModel;

  /// No description provided for @selectionPhotoPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Photo is visible only to you'**
  String get selectionPhotoPrivacy;

  /// No description provided for @selectionCreatingLook.
  ///
  /// In en, this message translates to:
  /// **'Creating your look...'**
  String get selectionCreatingLook;

  /// No description provided for @selectionTryingOn.
  ///
  /// In en, this message translates to:
  /// **'Trying on...'**
  String get selectionTryingOn;

  /// No description provided for @selectionOnModelBadge.
  ///
  /// In en, this message translates to:
  /// **'On model'**
  String get selectionOnModelBadge;

  /// No description provided for @selectionAddToCartWithSize.
  ///
  /// In en, this message translates to:
  /// **'Add · {size}'**
  String selectionAddToCartWithSize(Object size);

  /// No description provided for @selectionInCartWithSize.
  ///
  /// In en, this message translates to:
  /// **'In cart · {size}'**
  String selectionInCartWithSize(Object size);

  /// No description provided for @selectionSizeByPhoto.
  ///
  /// In en, this message translates to:
  /// **'Your photo size — {size}'**
  String selectionSizeByPhoto(Object size);

  /// No description provided for @selectionTryOtherItems.
  ///
  /// In en, this message translates to:
  /// **'Try other items'**
  String get selectionTryOtherItems;

  /// No description provided for @selectionFromCatalog.
  ///
  /// In en, this message translates to:
  /// **'From\ncatalog'**
  String get selectionFromCatalog;

  /// No description provided for @selectionAddedToast.
  ///
  /// In en, this message translates to:
  /// **'Added to cart · {title}, {size}'**
  String selectionAddedToast(Object size, Object title);

  /// No description provided for @photoshootWatchVideo.
  ///
  /// In en, this message translates to:
  /// **'Watch behind-the-scenes film'**
  String get photoshootWatchVideo;

  /// No description provided for @photoshootInThisShoot.
  ///
  /// In en, this message translates to:
  /// **'Featured pieces'**
  String get photoshootInThisShoot;

  /// No description provided for @videoItemsInClip.
  ///
  /// In en, this message translates to:
  /// **'{count} items in video'**
  String videoItemsInClip(Object count);

  /// No description provided for @lookbookTitle.
  ///
  /// In en, this message translates to:
  /// **'LOOKBOOK'**
  String get lookbookTitle;

  /// No description provided for @lookbookBuyLook.
  ///
  /// In en, this message translates to:
  /// **'Shop the look'**
  String get lookbookBuyLook;

  /// No description provided for @lookbookTryAi.
  ///
  /// In en, this message translates to:
  /// **'Try on with AI'**
  String get lookbookTryAi;

  /// No description provided for @authPhoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in or register'**
  String get authPhoneTitle;

  /// No description provided for @authPhoneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number, we\'ll send an SMS code.'**
  String get authPhoneSubtitle;

  /// No description provided for @authPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get authPhoneLabel;

  /// No description provided for @authPhoneErrorIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Enter the full number: +7 ··· ··· ·· ··'**
  String get authPhoneErrorIncomplete;

  /// No description provided for @authContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get authContinue;

  /// No description provided for @authOtpTitle.
  ///
  /// In en, this message translates to:
  /// **'SMS code'**
  String get authOtpTitle;

  /// No description provided for @authOtpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sent to {phone}'**
  String authOtpSubtitle(Object phone);

  /// No description provided for @authOtpErrorInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid code. Check your SMS or request a new one'**
  String get authOtpErrorInvalid;

  /// No description provided for @authConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get authConfirm;

  /// No description provided for @authResendCountdown.
  ///
  /// In en, this message translates to:
  /// **'Resend code in {time}'**
  String authResendCountdown(Object time);

  /// No description provided for @authResendAction.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get authResendAction;

  /// No description provided for @authNameTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s your name?'**
  String get authNameTitle;

  /// No description provided for @authNameSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We don\'t have this number yet. Just add your name and your account is ready.'**
  String get authNameSubtitle;

  /// No description provided for @authNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get authNameLabel;

  /// No description provided for @authNameErrorEmpty.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get authNameErrorEmpty;

  /// No description provided for @authConsentPrefix.
  ///
  /// In en, this message translates to:
  /// **'I accept the '**
  String get authConsentPrefix;

  /// No description provided for @authConsentTerms.
  ///
  /// In en, this message translates to:
  /// **'User Agreement'**
  String get authConsentTerms;

  /// No description provided for @authConsentAnd.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get authConsentAnd;

  /// No description provided for @authConsentPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get authConsentPrivacy;

  /// No description provided for @authConsentSuffix.
  ///
  /// In en, this message translates to:
  /// **''**
  String get authConsentSuffix;

  /// No description provided for @authCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get authCreateAccount;

  /// No description provided for @authTermsTitle.
  ///
  /// In en, this message translates to:
  /// **'User Agreement'**
  String get authTermsTitle;

  /// No description provided for @authPrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get authPrivacyTitle;

  /// No description provided for @authLegalPlaceholderBody.
  ///
  /// In en, this message translates to:
  /// **'The full document text is available at elemento78.kz.'**
  String get authLegalPlaceholderBody;

  /// No description provided for @clubTierTermsPending.
  ///
  /// In en, this message translates to:
  /// **'Terms to be announced'**
  String get clubTierTermsPending;

  /// No description provided for @cartItemUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Not enough stock available — reduce quantity or remove item'**
  String get cartItemUnavailable;

  /// No description provided for @cartItemMaxQuantityExceeded.
  ///
  /// In en, this message translates to:
  /// **'Maximum {count} available'**
  String cartItemMaxQuantityExceeded(int count);

  /// No description provided for @contactCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied'**
  String get contactCopied;

  /// No description provided for @contactPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get contactPhoneLabel;

  /// No description provided for @contactBoutiqueAddress.
  ///
  /// In en, this message translates to:
  /// **'Boutique address'**
  String get contactBoutiqueAddress;

  /// No description provided for @contactWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get contactWhatsapp;

  /// No description provided for @contactTelegram.
  ///
  /// In en, this message translates to:
  /// **'Telegram'**
  String get contactTelegram;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'kk', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'kk':
      return AppLocalizationsKk();
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
