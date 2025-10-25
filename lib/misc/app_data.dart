import 'package:intl/intl.dart';

class AppData {
  static const arabic = "ar";
  static const english = "en";

  static String language = AppData.arabic;

  static final dateFormatter = DateFormat("d-M-yyyy", "en_US");
  static final dateTimeFormatter = DateFormat("d-M-yyyy H:mm:ss zzz", "en_US");
  static final dateTimeWithoutTimeZoneFormatter =
      DateFormat("d-M-yyyy H:mm:ss", "en_US");
  static final displayDateTimeFormatter =
      DateFormat("d-M-yyyy hh:mm a", "en_US");
  static final timeFormatter = DateFormat("hh:mm a", AppData.language);
}
