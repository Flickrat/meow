import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'l10n/generated/app_localizations.dart';
import 'screens/home_screen.dart';
import 'services/ad_service.dart';
import 'services/cat_audio_engine.dart';
import 'services/locale_controller.dart';
import 'services/vip_service.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await LocaleController.instance.init();
  await VipService.instance.init();
  await CatAudioEngine.instance.init();
  await AdService.instance.init();
  runApp(const DrawCatMelodyApp());
}

class DrawCatMelodyApp extends StatefulWidget {
  const DrawCatMelodyApp({super.key});

  @override
  State<DrawCatMelodyApp> createState() => _DrawCatMelodyAppState();
}

class _DrawCatMelodyAppState extends State<DrawCatMelodyApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      AdService.instance.showAppOpenIfAvailable();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: LocaleController.instance,
      builder: (context, _) {
        return MaterialApp(
          title: 'Draw Cat Sound: Music Meow',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light,
          locale: LocaleController.instance.locale,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: AppLocalizations.supportedLocales,
          home: const HomeScreen(),
        );
      },
    );
  }
}
