import 'package:flutter/material.dart';
import '../../l10n/app_localizations.dart';
import '../sebha/presentation/sebha_tab.dart';
import '../adhkar/presentation/adhkar_tab.dart';
import '../settings/presentation/settings_tab.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.appTitle),
          bottom: TabBar(
            tabs: [
              Tab(icon: const Icon(Icons.touch_app), text: l10n.sebhaTab),
              Tab(icon: const Icon(Icons.menu_book), text: l10n.adhkarTab),
              Tab(icon: const Icon(Icons.settings), text: l10n.settingsTab),
            ],
          ),
        ),
        body: const TabBarView(
          children: [SebhaTab(), AdhkarTab(), SettingsTab()],
        ),
      ),
    );
  }
}
