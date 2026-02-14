// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Smart Sebha';

  @override
  String get sebhaTab => 'Sebha';

  @override
  String get adhkarTab => 'Adhkar';

  @override
  String get settingsTab => 'Settings';

  @override
  String get tapToCount => 'Tap to count';

  @override
  String get reset => 'Reset';

  @override
  String get total => 'Total';

  @override
  String get target => 'Target';

  @override
  String get totalLifetime => 'Lifetime Total';

  @override
  String get selectDhikr => 'Select Dhikr';

  @override
  String get subhanAllah => 'SubhanAllah';

  @override
  String get alhamdulillah => 'Alhamdulillah';

  @override
  String get allahuAkbar => 'Allahu Akbar';

  @override
  String get laIlahaIllallah => 'La ilaha illallah';

  @override
  String get astagfirullah => 'Astaghfirullah';

  @override
  String get laHawla => 'La hawla wa la quwwata illa billah';

  @override
  String get searchAdhkar => 'Search adhkar...';

  @override
  String get noResults => 'No results found';

  @override
  String times(int count) {
    return '$count times';
  }

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get language => 'Language';

  @override
  String get arabic => 'Arabic';

  @override
  String get english => 'English';

  @override
  String get theme => 'Theme';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get system => 'System';

  @override
  String get resetAllData => 'Reset All Data';

  @override
  String get resetConfirm => 'Are you sure you want to reset all data?';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get about => 'About';

  @override
  String get version => 'Version';

  @override
  String get appDescription =>
      'Smart Sebha is a digital tasbeeh counter and adhkar app based on Hisn Al-Muslim.';

  @override
  String get targetReached => 'Target reached!';

  @override
  String get appearance => 'Appearance';

  @override
  String get general => 'General';

  @override
  String get customTarget => 'Custom target';

  @override
  String get setTarget => 'Set Target';

  @override
  String get enterTarget => 'Enter target count';

  @override
  String get save => 'Save';

  @override
  String get play => 'Play';

  @override
  String get pause => 'Pause';

  @override
  String get stop => 'Stop';

  @override
  String get categories => 'Categories';

  @override
  String adhkarCount(int count) {
    return '$count adhkar';
  }

  @override
  String get addDhikr => 'Add Dhikr';

  @override
  String get dhikrNameAr => 'Dhikr name (Arabic)';

  @override
  String get dhikrNameEn => 'Dhikr name (English)';

  @override
  String get targetCount => 'Target count';

  @override
  String get add => 'Add';

  @override
  String get deleteDhikr => 'Delete Dhikr';

  @override
  String get deleteDhikrConfirm =>
      'Are you sure you want to delete this dhikr?';

  @override
  String get delete => 'Delete';

  @override
  String get dhikrAdded => 'Dhikr added successfully';

  @override
  String get dhikrDeleted => 'Dhikr deleted';
}
