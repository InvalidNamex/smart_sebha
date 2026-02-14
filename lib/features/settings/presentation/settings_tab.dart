import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../l10n/app_localizations.dart';
import '../../../core/localization/locale_cubit.dart';
import '../../../core/services/hive_service.dart';
import '../../../core/theme/theme_cubit.dart';
import '../../sebha/bloc/sebha_bloc.dart';
import '../../sebha/bloc/sebha_event.dart';

class SettingsTab extends StatelessWidget {
  const SettingsTab({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, themeState) {
        return BlocBuilder<LocaleCubit, LocaleState>(
          builder: (context, localeState) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                // Appearance section
                _SectionHeader(title: l10n.appearance),

                Card(
                  child: Column(
                    children: [
                      // Theme
                      ListTile(
                        leading: Icon(
                          themeState.themeMode == ThemeMode.dark
                              ? Icons.dark_mode
                              : Icons.light_mode,
                          color: theme.colorScheme.primary,
                        ),
                        trailing: SegmentedButton<ThemeMode>(
                          segments: [
                            ButtonSegment(
                              value: ThemeMode.light,
                              label: Text(
                                l10n.light,
                                style: const TextStyle(fontSize: 11),
                              ),
                              icon: const Icon(Icons.light_mode, size: 16),
                            ),
                            ButtonSegment(
                              value: ThemeMode.system,
                              label: Text(
                                l10n.system,
                                style: const TextStyle(fontSize: 11),
                              ),
                              icon: const Icon(Icons.auto_mode, size: 16),
                            ),
                            ButtonSegment(
                              value: ThemeMode.dark,
                              label: Text(
                                l10n.dark,
                                style: const TextStyle(fontSize: 11),
                              ),
                              icon: const Icon(Icons.dark_mode, size: 16),
                            ),
                          ],
                          selected: {themeState.themeMode},
                          onSelectionChanged: (modes) {
                            context.read<ThemeCubit>().setThemeMode(
                              modes.first,
                            );
                          },
                          style: ButtonStyle(
                            visualDensity: VisualDensity.compact,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // General section
                _SectionHeader(title: l10n.general),

                Card(
                  child: Column(
                    children: [
                      // Language
                      ListTile(
                        leading: Icon(
                          Icons.language,
                          color: theme.colorScheme.primary,
                        ),
                        title: Text(l10n.language),
                        trailing: SegmentedButton<String>(
                          segments: [
                            ButtonSegment(
                              value: 'ar',
                              label: Text(
                                l10n.arabic,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                            ButtonSegment(
                              value: 'en',
                              label: Text(
                                l10n.english,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ),
                          ],
                          selected: {localeState.locale.languageCode},
                          onSelectionChanged: (locales) {
                            context.read<LocaleCubit>().setLocale(
                              Locale(locales.first),
                            );
                          },
                          style: ButtonStyle(
                            visualDensity: VisualDensity.compact,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                        ),
                      ),

                      const Divider(height: 1),

                      // Reset data
                      ListTile(
                        leading: Icon(
                          Icons.delete_forever,
                          color: theme.colorScheme.error,
                        ),
                        title: Text(
                          l10n.resetAllData,
                          style: TextStyle(color: theme.colorScheme.error),
                        ),
                        onTap: () => _showResetDialog(context, l10n),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // About section
                _SectionHeader(title: l10n.about),

                Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: Icon(
                          Icons.info_outline,
                          color: theme.colorScheme.primary,
                        ),
                        title: Text(l10n.appTitle),
                        subtitle: Text(l10n.appDescription),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: Icon(
                          Icons.numbers,
                          color: theme.colorScheme.primary,
                        ),
                        title: Text(l10n.version),
                        trailing: const Text('1.0.0'),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showResetDialog(BuildContext context, AppLocalizations l10n) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.warning_amber, size: 48),
        title: Text(l10n.resetAllData),
        content: Text(l10n.resetConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () async {
              final hiveService = HiveService();
              await hiveService.clearAll();
              if (context.mounted) {
                context.read<SebhaBloc>().add(SebhaStarted());
              }
              if (dialogContext.mounted) {
                Navigator.pop(dialogContext);
              }
            },
            child: Text(l10n.confirm),
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(left: 4, right: 4, bottom: 8),
      child: Text(
        title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.colorScheme.primary,
        ),
      ),
    );
  }
}
