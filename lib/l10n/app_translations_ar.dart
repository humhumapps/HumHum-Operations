import 'app_translations.dart';

/// The translations for Arabic (`ar`).
class AppTrAr extends AppTr {
  AppTrAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'HumHum | هم هم';

  @override
  String get loginPrompt => 'الرجاء تسجيل الدخول';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get login => 'تسجيل الدخول';

  @override
  String get ordersStatus => 'حالة الطلبات';

  @override
  String get notAcceptedOrders => 'قيد الانتظار';

  @override
  String get acceptedByCaptain => 'تم قبول الطلب';

  @override
  String get captainPickedUp => 'تم استلام الطلب';

  @override
  String get captainDroppedOff => 'تم توصيل الطلب';

  @override
  String get canceledByClient => 'العميل ألغى الطلب';

  @override
  String get canceledByCaptain => 'المندوب ألغى الطلب';

  @override
  String get noCaptainsFound => 'لم يتم العثور على مندوب';

  @override
  String get ordersTime => 'وقت الطلبات';

  @override
  String get ordersSince => 'الطلبات منذ';

  @override
  String get all => 'الكل';

  @override
  String get fifteenMinutes => 'خمسة عشر دقيقة';

  @override
  String get thirteenMinutes => 'ثلاثون دقيقة';

  @override
  String get fortyFiveMinutes => 'خمس و أربعون دقيقة';

  @override
  String get oneHour => 'ساعة واحدة';

  @override
  String get twoHours => 'ساعتان';

  @override
  String get threeHours => 'ثلاث ساعات';

  @override
  String get sixHours => 'ست ساعات';

  @override
  String get twentyFourHours => 'أربعة و عشرون ساعة';

  @override
  String get orderLocation => 'مكان الطلب';

  @override
  String get pickUp => 'مكان الاستلام';

  @override
  String get dropOff => 'مكان التسليم';

  @override
  String get captainsFilters => 'تصفية المناديب';

  @override
  String get freeCaptains => 'مناديب غير مستلمين';

  @override
  String get captainsWithOneOrder => 'مناديب لديهم طلب';

  @override
  String get captainsWithTwoOrders => 'مناديب لديهم طلبين';

  @override
  String get companiesCaptains => 'مناديب الشركات المشغلة';

  @override
  String get captainsWithSalary => 'مناديب لديهم راتب';

  @override
  String get captainsWithMultipleOrders => 'مناديب لديهم كثر من طلبين';

  @override
  String get captainsWithoutSalary => 'مناديب مستقلين';

  @override
  String get settings => 'الإعدادات';

  @override
  String get centerMap => 'توسيط الخريطة';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get confirmedOrders => 'الطلبات المعلقة';

  @override
  String get acceptedOrders => 'الطلبات المقبولة';

  @override
  String get pickedUpOrders => 'الطلبات التي تم استلامها';

  @override
  String get droppedOffOrders => 'الطلبات التي تم تسليمها';

  @override
  String get cancelledOrders => 'الطلبات الملغية';

  @override
  String get noCaptainFoundOrders => 'طلبات لم يتم العثور على مندوب لها';

  @override
  String get orderDetails => 'تفاصيل الطلب';

  @override
  String get transferOrder => 'تحويل الطلب';

  @override
  String get changeCaptain => 'تغيير المندوب';

  @override
  String get search => 'بحث';

  @override
  String get searchByCaptainInfo => 'بحث بالاسم أو رقم الجوال';

  @override
  String get fromAddressHint => 'مكان الاستلام';

  @override
  String get toAddressHint => 'مكان التسليم';

  @override
  String get sendOrder => 'إرسال الطلب';

  @override
  String get orderSentSuccessfully => 'تم إرسال الطلب إلى المندوب بنجاح';

  @override
  String get orderTransferredSuccessfully => 'تم تحويل الطلب إلى المندوب بنجاح';

  @override
  String get offlineStatus => 'غير متصل';

  @override
  String get ok => 'موافق';

  @override
  String get cancel => 'إلغاء';

  @override
  String get errorRequired => 'هذا الحقل مطلوب';

  @override
  String get errorEmail => 'الرجاء كتابة بريد إلكتروني صحيح';

  @override
  String get errorSelectCaptain => 'الرجاء اختيار المندوب';

  @override
  String get errorConnection => 'خطأ في الاتصال. الرجاء التحقق من اتصالك بالانترنت';

  @override
  String get errorGeneral => 'حدث خطأ الرجاء المحاولة لاحقاً';
}
