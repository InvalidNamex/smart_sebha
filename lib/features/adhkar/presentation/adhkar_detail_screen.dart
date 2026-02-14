import 'package:flutter/material.dart';
import '../../../core/services/audio_service.dart';
import '../../../data/models/adhkar_category.dart';
import '../../../data/models/dhikr_item.dart';

class AdhkarDetailScreen extends StatefulWidget {
  final AdhkarCategory category;

  const AdhkarDetailScreen({super.key, required this.category});

  @override
  State<AdhkarDetailScreen> createState() => _AdhkarDetailScreenState();
}

class _AdhkarDetailScreenState extends State<AdhkarDetailScreen> {
  final AudioService _audioService = AudioService();
  int? _playingIndex;
  late List<int> _remainingCounts;

  @override
  void initState() {
    super.initState();
    _remainingCounts = widget.category.items.map((item) => item.count).toList();
  }

  @override
  void dispose() {
    _audioService.dispose();
    super.dispose();
  }

  void _onDhikrTap(int index) {
    setState(() {
      if (_remainingCounts[index] > 0) {
        _remainingCounts[index]--;
      }
    });
  }

  Future<void> _toggleAudio(int index, DhikrItem item) async {
    if (_playingIndex == index) {
      await _audioService.stop();
      setState(() => _playingIndex = null);
    } else {
      await _audioService.stop();
      setState(() => _playingIndex = index);
      try {
        await _audioService.playAsset(item.assetAudioPath);
      } catch (_) {
        // Audio file may not exist
      }
      // Reset playing state when done
      if (mounted) {
        setState(() => _playingIndex = null);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.category.category,
          style: const TextStyle(fontSize: 16),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: widget.category.items.length,
        itemBuilder: (context, index) {
          final item = widget.category.items[index];
          final remaining = _remainingCounts[index];
          final isDone = remaining == 0;

          return Card(
            color: isDone ? theme.colorScheme.primary.withAlpha(20) : null,
            child: InkWell(
              onTap: () => _onDhikrTap(index),
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Dhikr text
                    Text(
                      item.text,
                      style: TextStyle(
                        fontSize: 18,
                        height: 1.8,
                        color: isDone
                            ? theme.colorScheme.onSurface.withAlpha(120)
                            : null,
                      ),
                      textAlign: TextAlign.right,
                      textDirection: TextDirection.rtl,
                    ),
                    const SizedBox(height: 12),

                    // Bottom row: count badge, audio button
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        // Audio button
                        if (item.filename.isNotEmpty)
                          IconButton(
                            onPressed: () => _toggleAudio(index, item),
                            icon: Icon(
                              _playingIndex == index
                                  ? Icons.stop_circle
                                  : Icons.play_circle,
                              color: theme.colorScheme.primary,
                            ),
                            iconSize: 32,
                          )
                        else
                          const SizedBox(width: 48),

                        // Count badge
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: isDone
                                ? theme.colorScheme.primary
                                : theme.colorScheme.primary.withAlpha(30),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (isDone)
                                const Icon(
                                  Icons.check,
                                  color: Colors.white,
                                  size: 16,
                                )
                              else ...[
                                Text(
                                  '$remaining',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: theme.colorScheme.primary,
                                  ),
                                ),
                                Text(
                                  ' / ${item.count}',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: theme.colorScheme.primary.withAlpha(
                                      180,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
