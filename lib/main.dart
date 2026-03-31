import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';
import 'localization/locale_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final localeProvider = LocaleProvider();
  await localeProvider.initialize();
  runApp(const KrushiConnectApp());
}

class KrushiConnectApp extends StatefulWidget {
  const KrushiConnectApp({super.key});

  @override
  State<KrushiConnectApp> createState() => _KrushiConnectAppState();
}

class _KrushiConnectAppState extends State<KrushiConnectApp> {
  late LocaleProvider localeProvider;

  @override
  void initState() {
    super.initState();
    localeProvider = LocaleProvider();
    localeProvider.addListener(_onLanguageChanged);
  }

  @override
  void dispose() {
    localeProvider.removeListener(_onLanguageChanged);
    super.dispose();
  }

  void _onLanguageChanged() {
    setState(() {
      // Rebuild the app when language changes
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KrushiConnect+',
      theme: AppTheme.lightTheme,
      debugShowCheckedModeBanner: false,
      home: LoginScreen(key: ValueKey(localeProvider.currentLanguage)),
    );
  }
}

