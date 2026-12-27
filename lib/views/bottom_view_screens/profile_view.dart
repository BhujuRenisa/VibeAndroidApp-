import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Container(
        color: AppColorsCore.background,
        child: const Center(
          child: Text('Profile page', 
          style: TextStyle(
            fontSize: 24, 
            fontWeight: FontWeight.bold, 
            color: AppColorsCore.textDark, 
          ),)
        ),
      ),
    ); 
  }
}