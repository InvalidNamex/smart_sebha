import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'app.dart';
import 'core/localization/locale_cubit.dart';
import 'core/services/hive_service.dart';
import 'core/services/prefs_service.dart';
import 'core/theme/theme_cubit.dart';
import 'data/repositories/adhkar_repository.dart';
import 'data/repositories/sebha_repository.dart';
import 'features/adhkar/bloc/adhkar_bloc.dart';
import 'features/adhkar/bloc/adhkar_event.dart';
import 'features/sebha/bloc/sebha_bloc.dart';
import 'features/sebha/bloc/sebha_event.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Lock orientation to portrait
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Initialize services
  final hiveService = HiveService();
  await hiveService.init();

  final prefsService = PrefsService();
  await prefsService.init();

  // Create repositories
  final adhkarRepository = AdhkarRepository();
  final sebhaRepository = SebhaRepository(hiveService);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => ThemeCubit(prefsService)..loadTheme(),
        ),
        BlocProvider(
          create: (_) => LocaleCubit(prefsService)..loadLocale(),
        ),
        BlocProvider(
          create: (_) => SebhaBloc(sebhaRepository)..add(SebhaStarted()),
        ),
        BlocProvider(
          create: (_) => AdhkarBloc(adhkarRepository)..add(AdhkarLoadRequested()),
        ),
      ],
      child: const SmartSebhaApp(),
    ),
  );
}
