import 'package:material_ui/material_ui.dart';
import 'package:vibe/theme/app_colors_core.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    fontFamily: 'Roboto',
    scaffoldBackgroundColor: AppColorsCore.background,
    primaryColor: AppColorsCore.button,
    useMaterial3: true,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColorsCore.background,
      foregroundColor: AppColorsCore.textDark,
      elevation: 0,
    ),
  );
}
