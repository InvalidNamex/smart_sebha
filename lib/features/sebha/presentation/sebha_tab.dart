import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/localization/locale_cubit.dart';
import '../bloc/sebha_bloc.dart';
import '../bloc/sebha_event.dart';
import '../bloc/sebha_state.dart';

class SebhaTab extends StatelessWidget {
  const SebhaTab({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SebhaBloc, SebhaState>(
      listenWhen: (prev, curr) => !prev.targetReached && curr.targetReached,
      listener: (context, state) {
        if (state.targetReached) {
          HapticFeedback.heavyImpact();
          _showTargetReachedDialog(context);
        }
      },
      builder: (context, state) {
        final l10n = AppLocalizations.of(context)!;
        final theme = Theme.of(context);
        final isDark = theme.brightness == Brightness.dark;
        final langCode = context.watch<LocaleCubit>().state.locale.languageCode;

        return Column(
          children: [
            // Preset selector
            _buildPresetSelector(context, state, langCode, theme),

            // Main counter area
            Expanded(
              child: GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.read<SebhaBloc>().add(SebhaTapped());
                },
                child: Container(
                  color: Colors.transparent,
                  child: Center(
                    child: _SebhaCounter(
                      currentCount: state.currentCount,
                      targetCount: state.targetCount,
                      isDark: isDark,
                    ),
                  ),
                ),
              ),
            ),

            // Bottom controls
            _buildBottomControls(context, state, l10n, theme),
          ],
        );
      },
    );
  }

  Widget _buildPresetSelector(
    BuildContext context,
    SebhaState state,
    String langCode,
    ThemeData theme,
  ) {
    if (state.presets.isEmpty) return const SizedBox.shrink();

    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: state.presets.length + 1,
        separatorBuilder: (context2, index2) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          // Last item is the "Add" button
          if (index == state.presets.length) {
            return ActionChip(
              avatar: const Icon(Icons.add, size: 18),
              label: Text(
                AppLocalizations.of(context)!.addDhikr,
                style: const TextStyle(fontSize: 13),
              ),
              onPressed: () => _showAddDhikrDialog(context),
            );
          }

          final preset = state.presets[index];
          final isActive = index == state.activePresetIndex;
          return GestureDetector(
            onLongPress: () =>
                _showDeleteDhikrDialog(context, index, preset.getName(langCode)),
            child: ChoiceChip(
              label: Text(
                preset.getName(langCode),
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                ),
              ),
              selected: isActive,
              selectedColor: theme.colorScheme.primary.withAlpha(50),
              onSelected: (_) {
                context.read<SebhaBloc>().add(SebhaPresetChanged(index));
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomControls(
    BuildContext context,
    SebhaState state,
    AppLocalizations l10n,
    ThemeData theme,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Target info
          Text(
            '${l10n.target}: ${state.targetCount}',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withAlpha(150),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${l10n.totalLifetime}: ${state.totalLifetimeCount}',
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurface.withAlpha(120),
            ),
          ),
          const SizedBox(height: 16),
          // Reset button
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FilledButton.tonalIcon(
                onPressed: () {
                  context.read<SebhaBloc>().add(SebhaReset());
                },
                icon: const Icon(Icons.refresh),
                label: Text(l10n.reset),
              ),
              const SizedBox(width: 12),
              OutlinedButton.icon(
                onPressed: () => _showTargetDialog(context, state, l10n),
                icon: const Icon(Icons.flag),
                label: Text(l10n.setTarget),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showTargetDialog(
    BuildContext context,
    SebhaState state,
    AppLocalizations l10n,
  ) {
    final controller = TextEditingController(
      text: state.targetCount.toString(),
    );
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.setTarget),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(hintText: l10n.enterTarget),
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              final value = int.tryParse(controller.text);
              if (value != null && value > 0) {
                context.read<SebhaBloc>().add(SebhaTargetUpdated(value));
              }
              Navigator.pop(dialogContext);
            },
            child: Text(l10n.save),
          ),
        ],
      ),
    );
  }

  void _showAddDhikrDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final arController = TextEditingController();
    final enController = TextEditingController();
    final targetController = TextEditingController(text: '33');

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.addDhikr),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: arController,
                decoration: InputDecoration(
                  labelText: l10n.dhikrNameAr,
                  hintText: 'سبحان الله وبحمده',
                ),
                textDirection: TextDirection.rtl,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: enController,
                decoration: InputDecoration(
                  labelText: l10n.dhikrNameEn,
                  hintText: 'SubhanAllahi wa bihamdihi',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: targetController,
                decoration: InputDecoration(labelText: l10n.targetCount),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              final nameAr = arController.text.trim();
              final nameEn = enController.text.trim();
              final target = int.tryParse(targetController.text) ?? 33;

              if (nameAr.isEmpty && nameEn.isEmpty) return;

              context.read<SebhaBloc>().add(SebhaPresetAdded(
                    nameAr: nameAr.isNotEmpty ? nameAr : nameEn,
                    nameEn: nameEn.isNotEmpty ? nameEn : nameAr,
                    targetCount: target > 0 ? target : 33,
                  ));
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.dhikrAdded)),
              );
            },
            child: Text(l10n.add),
          ),
        ],
      ),
    );
  }

  void _showDeleteDhikrDialog(
    BuildContext context,
    int index,
    String name,
  ) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.delete_outline, size: 40),
        title: Text(l10n.deleteDhikr),
        content: Text('${l10n.deleteDhikrConfirm}\n\n"$name"'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () {
              context.read<SebhaBloc>().add(SebhaPresetDeleted(index));
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(l10n.dhikrDeleted)),
              );
            },
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
  }

  void _showTargetReachedDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(
          Icons.check_circle,
          color: AppColors.successGreen,
          size: 48,
        ),
        title: Text(l10n.targetReached),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () {
              context.read<SebhaBloc>().add(SebhaReset());
              Navigator.pop(dialogContext);
            },
            child: Text(l10n.reset),
          ),
        ],
      ),
    );
  }
}

class _SebhaCounter extends StatefulWidget {
  final int currentCount;
  final int targetCount;
  final bool isDark;

  const _SebhaCounter({
    required this.currentCount,
    required this.targetCount,
    required this.isDark,
  });

  @override
  State<_SebhaCounter> createState() => _SebhaCounterState();
}

class _SebhaCounterState extends State<_SebhaCounter>
    with SingleTickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _pulseAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void didUpdateWidget(covariant _SebhaCounter oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentCount != widget.currentCount) {
      _pulseController.forward().then((_) => _pulseController.reverse());
    }
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final progress = widget.targetCount > 0
        ? widget.currentCount / widget.targetCount
        : 0.0;
    final beadColor = widget.isDark
        ? AppColors.sebhaBeadColorDark
        : AppColors.sebhaBeadColor;

    return ScaleTransition(
      scale: _pulseAnimation,
      child: SizedBox(
        width: 240,
        height: 240,
        child: CustomPaint(
          painter: _SebhaRingPainter(
            progress: progress.clamp(0.0, 1.0),
            activeColor: beadColor,
            backgroundColor: widget.isDark
                ? Colors.white24
                : Colors.grey.shade300,
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '${widget.currentCount}',
                  style: TextStyle(
                    fontSize: 64,
                    fontWeight: FontWeight.bold,
                    color: beadColor,
                  ),
                ),
                Text(
                  '/ ${widget.targetCount}',
                  style: TextStyle(
                    fontSize: 18,
                    color: widget.isDark
                        ? Colors.white54
                        : Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SebhaRingPainter extends CustomPainter {
  final double progress;
  final Color activeColor;
  final Color backgroundColor;

  _SebhaRingPainter({
    required this.progress,
    required this.activeColor,
    required this.backgroundColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 12;
    const strokeWidth = 10.0;

    // Background ring
    final bgPaint = Paint()
      ..color = backgroundColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center, radius, bgPaint);

    // Progress arc
    final progressPaint = Paint()
      ..color = activeColor
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      progressPaint,
    );

    // Beads (small dots along the ring)
    final beadCount = 33;
    final beadPaint = Paint()..style = PaintingStyle.fill;

    for (int i = 0; i < beadCount; i++) {
      final angle = -math.pi / 2 + (2 * math.pi * i / beadCount);
      final beadCenter = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );

      final beadProgress = i / beadCount;
      beadPaint.color = beadProgress <= progress
          ? activeColor
          : backgroundColor.withAlpha(100);

      canvas.drawCircle(beadCenter, 3, beadPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _SebhaRingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
