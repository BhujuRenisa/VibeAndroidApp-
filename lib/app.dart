import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';
import 'package:vibe/views/dashboard_view.dart';
// import 'package:vibe/views/login_view_page.dart';
// import 'package:vibe/views/splash_view.dart';

class VibeApp extends StatelessWidget {
  const VibeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Vibe",
      theme: ThemeData(
        scaffoldBackgroundColor: AppColorsCore.background, 
        primaryColor: AppColorsCore.button,
        useMaterial3: true, 
      ),
      home: const DashboardView(),
    );
  }
}
