import 'package:hive/hive.dart';

part 'sebha_preset.g.dart';

@HiveType(typeId: 0)
class SebhaPreset extends HiveObject {
  @HiveField(0)
  final String nameAr;

  @HiveField(1)
  final String nameEn;

  @HiveField(2)
  int targetCount;

  @HiveField(3)
  int totalCount;

  @HiveField(4)
  int currentCount;

  SebhaPreset({
    required this.nameAr,
    required this.nameEn,
    this.targetCount = 33,
    this.totalCount = 0,
    this.currentCount = 0,
  });

  String getName(String languageCode) => languageCode == 'ar' ? nameAr : nameEn;

  static List<SebhaPreset> get defaults => [
    SebhaPreset(nameAr: 'سبحان الله', nameEn: 'SubhanAllah', targetCount: 33),
    SebhaPreset(nameAr: 'الحمد لله', nameEn: 'Alhamdulillah', targetCount: 33),
    SebhaPreset(nameAr: 'الله أكبر', nameEn: 'Allahu Akbar', targetCount: 34),
    SebhaPreset(
      nameAr: 'لا إله إلا الله',
      nameEn: 'La ilaha illallah',
      targetCount: 100,
    ),
    SebhaPreset(
      nameAr: 'أستغفر الله',
      nameEn: 'Astaghfirullah',
      targetCount: 100,
    ),
    SebhaPreset(
      nameAr: 'لا حول ولا قوة إلا بالله',
      nameEn: 'La hawla wa la quwwata illa billah',
      targetCount: 33,
    ),
  ];
}
