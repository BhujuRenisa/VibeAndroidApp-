
import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';

class ButtonWidget extends StatelessWidget {
  final String buttonText; 
  final VoidCallback onPressed;

  const ButtonWidget({
    super.key,
    required this.buttonText, 
    required this.onPressed, 
    });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,

      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColorsCore.button,
          foregroundColor: AppColorsCore.textDark,
          elevation: 0, 
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15), 
          ), 
        ), 
        child: Text(
          buttonText, 
          style: TextStyle(
            fontSize: 16, 
            fontWeight: FontWeight.bold, 
          ),
        ),
      ),
    );
  }
}