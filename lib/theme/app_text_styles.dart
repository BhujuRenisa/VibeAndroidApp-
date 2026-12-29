import 'package:material_ui/material_ui.dart';
import 'package:vibe/theme/app_colors_core.dart';

class AppTextStyles {
  static const heading = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: AppColorsCore.textDark,
  );

  static const subHeading = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColorsCore.textDark,
  );

  static const title = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColorsCore.textDark,
  );

  static const body = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColorsCore.textDark,
  );

  static const description = TextStyle(
    fontSize: 13,
    color: AppColorsCore.textGrey,
  );

  static const button = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.bold,
    color: AppColorsCore.textDark,
  );
}
