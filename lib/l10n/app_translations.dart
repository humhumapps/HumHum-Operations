import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_translations_ar.dart';
import 'app_translations_en.dart';

/// Callers can lookup localized strings with an instance of AppTr
/// returned by `AppTr.of(context)`.
///
/// Applications need to include `AppTr.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_translations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppTr.localizationsDelegates,
///   supportedLocales: AppTr.supportedLocales,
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
/// be consistent with the languages listed in the AppTr.supportedLocales
/// property.
abstract class AppTr {
  AppTr(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppTr of(BuildContext context) {
    return Localizations.of<AppTr>(context, AppTr)!;
  }

  static const LocalizationsDelegate<AppTr> delegate = _AppTrDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en')
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'HumHum | هم هم'**
  String get appName;

  /// No description provided for @loginPrompt.
  ///
  /// In en, this message translates to:
  /// **'Please login'**
  String get loginPrompt;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @ordersStatus.
  ///
  /// In en, this message translates to:
  /// **'Orders status'**
  String get ordersStatus;

  /// No description provided for @notAcceptedOrders.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get notAcceptedOrders;

  /// No description provided for @acceptedByCaptain.
  ///
  /// In en, this message translates to:
  /// **'Accepted order'**
  String get acceptedByCaptain;

  /// No description provided for @captainPickedUp.
  ///
  /// In en, this message translates to:
  /// **'Picked up order'**
  String get captainPickedUp;

  /// No description provided for @captainDroppedOff.
  ///
  /// In en, this message translates to:
  /// **'Dropped off order'**
  String get captainDroppedOff;

  /// No description provided for @canceledByClient.
  ///
  /// In en, this message translates to:
  /// **'Client canceled order'**
  String get canceledByClient;

  /// No description provided for @canceledByCaptain.
  ///
  /// In en, this message translates to:
  /// **'Captain canceled order'**
  String get canceledByCaptain;

  /// No description provided for @noCaptainsFound.
  ///
  /// In en, this message translates to:
  /// **'No captain found'**
  String get noCaptainsFound;

  /// No description provided for @ordersTime.
  ///
  /// In en, this message translates to:
  /// **'Orders time'**
  String get ordersTime;

  /// No description provided for @ordersSince.
  ///
  /// In en, this message translates to:
  /// **'Orders since'**
  String get ordersSince;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @fifteenMinutes.
  ///
  /// In en, this message translates to:
  /// **'Fifteen minutes'**
  String get fifteenMinutes;

  /// No description provided for @thirteenMinutes.
  ///
  /// In en, this message translates to:
  /// **'Thirteen minutes'**
  String get thirteenMinutes;

  /// No description provided for @fortyFiveMinutes.
  ///
  /// In en, this message translates to:
  /// **'Forty five minutes'**
  String get fortyFiveMinutes;

  /// No description provided for @oneHour.
  ///
  /// In en, this message translates to:
  /// **'One hour'**
  String get oneHour;

  /// No description provided for @twoHours.
  ///
  /// In en, this message translates to:
  /// **'Two hours'**
  String get twoHours;

  /// No description provided for @threeHours.
  ///
  /// In en, this message translates to:
  /// **'Three hours'**
  String get threeHours;

  /// No description provided for @sixHours.
  ///
  /// In en, this message translates to:
  /// **'Six hours'**
  String get sixHours;

  /// No description provided for @twentyFourHours.
  ///
  /// In en, this message translates to:
  /// **'Twenty four hours'**
  String get twentyFourHours;

  /// No description provided for @orderLocation.
  ///
  /// In en, this message translates to:
  /// **'Order location'**
  String get orderLocation;

  /// No description provided for @pickUp.
  ///
  /// In en, this message translates to:
  /// **'Pick up'**
  String get pickUp;

  /// No description provided for @dropOff.
  ///
  /// In en, this message translates to:
  /// **'Drop off'**
  String get dropOff;

  /// No description provided for @captainsFilters.
  ///
  /// In en, this message translates to:
  /// **'Filter captains'**
  String get captainsFilters;

  /// No description provided for @freeCaptains.
  ///
  /// In en, this message translates to:
  /// **'Free captains'**
  String get freeCaptains;

  /// No description provided for @captainsWithOneOrder.
  ///
  /// In en, this message translates to:
  /// **'Captains with one order'**
  String get captainsWithOneOrder;

  /// No description provided for @captainsWithTwoOrders.
  ///
  /// In en, this message translates to:
  /// **'Captains with two orders'**
  String get captainsWithTwoOrders;

  /// No description provided for @companiesCaptains.
  ///
  /// In en, this message translates to:
  /// **'Companies captains'**
  String get companiesCaptains;

  /// No description provided for @captainsWithSalary.
  ///
  /// In en, this message translates to:
  /// **'Captains with salary'**
  String get captainsWithSalary;

  /// No description provided for @captainsWithMultipleOrders.
  ///
  /// In en, this message translates to:
  /// **'Captains with more than two orders'**
  String get captainsWithMultipleOrders;

  /// No description provided for @captainsWithoutSalary.
  ///
  /// In en, this message translates to:
  /// **'Freelancers captains'**
  String get captainsWithoutSalary;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @centerMap.
  ///
  /// In en, this message translates to:
  /// **'Center the map'**
  String get centerMap;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @confirmedOrders.
  ///
  /// In en, this message translates to:
  /// **'Pending orders'**
  String get confirmedOrders;

  /// No description provided for @acceptedOrders.
  ///
  /// In en, this message translates to:
  /// **'Accepted orders'**
  String get acceptedOrders;

  /// No description provided for @pickedUpOrders.
  ///
  /// In en, this message translates to:
  /// **'Picked up orders'**
  String get pickedUpOrders;

  /// No description provided for @droppedOffOrders.
  ///
  /// In en, this message translates to:
  /// **'Dropped off orders'**
  String get droppedOffOrders;

  /// No description provided for @cancelledOrders.
  ///
  /// In en, this message translates to:
  /// **'Cancelled orders'**
  String get cancelledOrders;

  /// No description provided for @noCaptainFoundOrders.
  ///
  /// In en, this message translates to:
  /// **'No captain found orders'**
  String get noCaptainFoundOrders;

  /// No description provided for @orderDetails.
  ///
  /// In en, this message translates to:
  /// **'Order details'**
  String get orderDetails;

  /// No description provided for @transferOrder.
  ///
  /// In en, this message translates to:
  /// **'Transfer order'**
  String get transferOrder;

  /// No description provided for @changeCaptain.
  ///
  /// In en, this message translates to:
  /// **'Change captain'**
  String get changeCaptain;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @searchByCaptainInfo.
  ///
  /// In en, this message translates to:
  /// **'Search by name or mobile number'**
  String get searchByCaptainInfo;

  /// No description provided for @fromAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Pick up location'**
  String get fromAddressHint;

  /// No description provided for @toAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Drop off location'**
  String get toAddressHint;

  /// No description provided for @sendOrder.
  ///
  /// In en, this message translates to:
  /// **'Send order'**
  String get sendOrder;

  /// No description provided for @orderSentSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Order was sent to captain successfully'**
  String get orderSentSuccessfully;

  /// No description provided for @orderTransferredSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Order was transferred to captain successfully'**
  String get orderTransferredSuccessfully;

  /// No description provided for @offlineStatus.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offlineStatus;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @errorRequired.
  ///
  /// In en, this message translates to:
  /// **'This field is required'**
  String get errorRequired;

  /// No description provided for @errorEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email'**
  String get errorEmail;

  /// No description provided for @errorSelectCaptain.
  ///
  /// In en, this message translates to:
  /// **'Please select a captain'**
  String get errorSelectCaptain;

  /// No description provided for @errorConnection.
  ///
  /// In en, this message translates to:
  /// **'Failed to connect. Please check your internet connection'**
  String get errorConnection;

  /// No description provided for @errorGeneral.
  ///
  /// In en, this message translates to:
  /// **'An error occurred please try again later'**
  String get errorGeneral;
}

class _AppTrDelegate extends LocalizationsDelegate<AppTr> {
  const _AppTrDelegate();

  @override
  Future<AppTr> load(Locale locale) {
    return SynchronousFuture<AppTr>(lookupAppTr(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppTrDelegate old) => false;
}

AppTr lookupAppTr(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppTrAr();
    case 'en': return AppTrEn();
  }

  throw FlutterError(
    'AppTr.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
