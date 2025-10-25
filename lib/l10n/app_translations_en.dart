import 'app_translations.dart';

/// The translations for English (`en`).
class AppTrEn extends AppTr {
  AppTrEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'HumHum | هم هم';

  @override
  String get loginPrompt => 'Please login';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get login => 'Login';

  @override
  String get ordersStatus => 'Orders status';

  @override
  String get notAcceptedOrders => 'Pending';

  @override
  String get acceptedByCaptain => 'Accepted order';

  @override
  String get captainPickedUp => 'Picked up order';

  @override
  String get captainDroppedOff => 'Dropped off order';

  @override
  String get canceledByClient => 'Client canceled order';

  @override
  String get canceledByCaptain => 'Captain canceled order';

  @override
  String get noCaptainsFound => 'No captain found';

  @override
  String get ordersTime => 'Orders time';

  @override
  String get ordersSince => 'Orders since';

  @override
  String get all => 'All';

  @override
  String get fifteenMinutes => 'Fifteen minutes';

  @override
  String get thirteenMinutes => 'Thirteen minutes';

  @override
  String get fortyFiveMinutes => 'Forty five minutes';

  @override
  String get oneHour => 'One hour';

  @override
  String get twoHours => 'Two hours';

  @override
  String get threeHours => 'Three hours';

  @override
  String get sixHours => 'Six hours';

  @override
  String get twentyFourHours => 'Twenty four hours';

  @override
  String get orderLocation => 'Order location';

  @override
  String get pickUp => 'Pick up';

  @override
  String get dropOff => 'Drop off';

  @override
  String get captainsFilters => 'Filter captains';

  @override
  String get freeCaptains => 'Free captains';

  @override
  String get captainsWithOneOrder => 'Captains with one order';

  @override
  String get captainsWithTwoOrders => 'Captains with two orders';

  @override
  String get companiesCaptains => 'Companies captains';

  @override
  String get captainsWithSalary => 'Captains with salary';

  @override
  String get captainsWithMultipleOrders => 'Captains with more than two orders';

  @override
  String get captainsWithoutSalary => 'Freelancers captains';

  @override
  String get settings => 'Settings';

  @override
  String get centerMap => 'Center the map';

  @override
  String get signOut => 'Sign out';

  @override
  String get confirmedOrders => 'Pending orders';

  @override
  String get acceptedOrders => 'Accepted orders';

  @override
  String get pickedUpOrders => 'Picked up orders';

  @override
  String get droppedOffOrders => 'Dropped off orders';

  @override
  String get cancelledOrders => 'Cancelled orders';

  @override
  String get noCaptainFoundOrders => 'No captain found orders';

  @override
  String get orderDetails => 'Order details';

  @override
  String get transferOrder => 'Transfer order';

  @override
  String get changeCaptain => 'Change captain';

  @override
  String get search => 'Search';

  @override
  String get searchByCaptainInfo => 'Search by name or mobile number';

  @override
  String get fromAddressHint => 'Pick up location';

  @override
  String get toAddressHint => 'Drop off location';

  @override
  String get sendOrder => 'Send order';

  @override
  String get orderSentSuccessfully => 'Order was sent to captain successfully';

  @override
  String get orderTransferredSuccessfully => 'Order was transferred to captain successfully';

  @override
  String get offlineStatus => 'Offline';

  @override
  String get ok => 'OK';

  @override
  String get cancel => 'Cancel';

  @override
  String get errorRequired => 'This field is required';

  @override
  String get errorEmail => 'Please enter a valid email';

  @override
  String get errorSelectCaptain => 'Please select a captain';

  @override
  String get errorConnection => 'Failed to connect. Please check your internet connection';

  @override
  String get errorGeneral => 'An error occurred please try again later';
}
