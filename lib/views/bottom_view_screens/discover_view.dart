import 'package:flutter/material.dart';
import 'package:vibe/core/app_colors_core.dart';

class DiscoverView extends StatelessWidget {
  const DiscoverView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Container(
        color: AppColorsCore.background,
        child: const Center(
          child: Text('Discover Page', 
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