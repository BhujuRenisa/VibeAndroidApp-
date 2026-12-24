import 'package:flutter/material.dart';
import 'package:vibe/core/app_colors_core.dart';

class MatchesView extends StatelessWidget {
  const MatchesView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Container(
        color: AppColorsCore.background,
        child: const Center(
          child: Text('Match Page', 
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