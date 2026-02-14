import 'dhikr_item.dart';

class AdhkarCategory {
  final int id;
  final String category;
  final String audio;
  final String filename;
  final List<DhikrItem> items;

  const AdhkarCategory({
    required this.id,
    required this.category,
    required this.audio,
    required this.filename,
    required this.items,
  });

  factory AdhkarCategory.fromJson(Map<String, dynamic> json) {
    final array = json['array'] as List<dynamic>? ?? [];
    return AdhkarCategory(
      id: json['id'] as int,
      category: json['category'] as String,
      audio: (json['audio'] as String?) ?? '',
      filename: (json['filename'] as String?) ?? '',
      items: array
          .map((e) => DhikrItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }

  /// Returns the asset path for this category's audio file
  String get assetAudioPath => 'resources/audio/$filename.mp3';

  int get totalAdhkar => items.length;
}
