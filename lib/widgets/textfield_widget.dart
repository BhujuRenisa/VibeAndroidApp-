import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';

class TextfieldWidget extends StatelessWidget {

  final String hintText; 
  final IconData prefixIcon; 
  final bool isPassword; 
  final TextInputType keyboardType; 

  const TextfieldWidget({
    super.key,
    required this.hintText, 
    required this.prefixIcon, 
    this.isPassword = false, 
    this.keyboardType = TextInputType.text, 
    }); 
  

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: isPassword,
      keyboardType: keyboardType,
      decoration:InputDecoration(
        hintText: hintText, 
        hintStyle: TextStyle(
          color: AppColorsCore.textGrey, 
        ), 
        prefixIcon: Icon(
          prefixIcon, 
          color: AppColorsCore.textDark,
        ), 
        filled: true, 
        fillColor: AppColorsCore.field, 

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10), 
          borderSide: BorderSide.none, 
        ),
      ),
    );
  }
}