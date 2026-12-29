import 'package:material_ui/material_ui.dart';
import 'package:vibe/theme/app_theme.dart';
import 'package:vibe/views/splash_view.dart';

class VibeApp extends StatelessWidget {
  const VibeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Vibe',
      theme: AppTheme.lightTheme,
      home: const SplashView(),
    );
  }
}
