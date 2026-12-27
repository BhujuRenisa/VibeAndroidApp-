
import 'package:material_ui/material_ui.dart';

class LogoWidget extends StatelessWidget {
  final double iconSize; 
  
  

  const LogoWidget({
    super.key, 
    this.iconSize = 60, 
    
    });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      
      children: [
        Image.asset(
          'assets/images/vibe_app.png', 
          height: iconSize,
          fit: BoxFit.contain, 
        ), 
      ],
    );
  }
}