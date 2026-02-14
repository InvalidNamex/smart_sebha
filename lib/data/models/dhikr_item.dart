class DhikrItem {
  final int id;
  final String text;
  final int count;
  final String audio;
  final String filename;

  const DhikrItem({
    required this.id,
    required this.text,
    required this.count,
    required this.audio,
    required this.filename,
  });

  factory DhikrItem.fromJson(Map<String, dynamic> json) {
    return DhikrItem(
      id: json['id'] as int,
      text: json['text'] as String,
      count: json['count'] as int,
      audio: (json['audio'] as String?) ?? '',
      filename: (json['filename'] as String?) ?? '',
    );
  }

  /// Returns the asset path for this dhikr's audio file
  String get assetAudioPath => 'resources/audio/$filename.mp3';
}
