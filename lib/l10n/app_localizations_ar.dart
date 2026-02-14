// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'المسبحة الذكية';

  @override
  String get sebhaTab => 'مسبحة';

  @override
  String get adhkarTab => 'أذكار';

  @override
  String get settingsTab => 'الإعدادات';

  @override
  String get tapToCount => 'اضغط للعدّ';

  @override
  String get reset => 'إعادة تعيين';

  @override
  String get total => 'المجموع';

  @override
  String get target => 'الهدف';

  @override
  String get totalLifetime => 'المجموع الكلي';

  @override
  String get selectDhikr => 'اختر الذكر';

  @override
  String get subhanAllah => 'سبحان الله';

  @override
  String get alhamdulillah => 'الحمد لله';

  @override
  String get allahuAkbar => 'الله أكبر';

  @override
  String get laIlahaIllallah => 'لا إله إلا الله';

  @override
  String get astagfirullah => 'أستغفر الله';

  @override
  String get laHawla => 'لا حول ولا قوة إلا بالله';

  @override
  String get searchAdhkar => 'ابحث في الأذكار...';

  @override
  String get noResults => 'لا توجد نتائج';

  @override
  String times(int count) {
    return '$count مرات';
  }

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get language => 'اللغة';

  @override
  String get arabic => 'العربية';

  @override
  String get english => 'الإنجليزية';

  @override
  String get theme => 'المظهر';

  @override
  String get light => 'فاتح';

  @override
  String get dark => 'داكن';

  @override
  String get system => 'تلقائي';

  @override
  String get resetAllData => 'مسح جميع البيانات';

  @override
  String get resetConfirm => 'هل أنت متأكد من مسح جميع البيانات؟';

  @override
  String get cancel => 'إلغاء';

  @override
  String get confirm => 'تأكيد';

  @override
  String get about => 'حول التطبيق';

  @override
  String get version => 'الإصدار';

  @override
  String get appDescription =>
      'المسبحة الذكية هو تطبيق تسبيح رقمي وأذكار من كتاب حصن المسلم.';

  @override
  String get targetReached => 'تم الوصول للهدف!';

  @override
  String get appearance => 'المظهر';

  @override
  String get general => 'عام';

  @override
  String get customTarget => 'هدف مخصص';

  @override
  String get setTarget => 'تحديد الهدف';

  @override
  String get enterTarget => 'أدخل العدد المستهدف';

  @override
  String get save => 'حفظ';

  @override
  String get play => 'تشغيل';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get stop => 'إيقاف';

  @override
  String get categories => 'الفئات';

  @override
  String adhkarCount(int count) {
    return '$count أذكار';
  }

  @override
  String get addDhikr => 'إضافة ذكر';

  @override
  String get dhikrNameAr => 'اسم الذكر (بالعربية)';

  @override
  String get dhikrNameEn => 'اسم الذكر (بالإنجليزية)';

  @override
  String get targetCount => 'العدد المستهدف';

  @override
  String get add => 'إضافة';

  @override
  String get deleteDhikr => 'حذف الذكر';

  @override
  String get deleteDhikrConfirm => 'هل أنت متأكد من حذف هذا الذكر؟';

  @override
  String get delete => 'حذف';

  @override
  String get dhikrAdded => 'تمت إضافة الذكر بنجاح';

  @override
  String get dhikrDeleted => 'تم حذف الذكر';
}
