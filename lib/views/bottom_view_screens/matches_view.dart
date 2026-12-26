import 'package:flutter/material.dart';
import 'package:vibe/core/app_colors_core.dart';

class MatchesView extends StatelessWidget {
  const MatchesView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Container(
        color: AppColorsCore.background,
        child: ListView(
          padding: EdgeInsets.all(16),
          children: [
            Text("Your Matches", 
            style: TextStyle(
              fontSize: 23, 
              fontWeight: FontWeight.bold,
              color: AppColorsCore.textDark, 
            ),
          ),
          SizedBox(height: 6), 

          Text("People who share a vibe with you!!", 
            style: TextStyle(
              fontSize: 15, 
              color: AppColorsCore.textGrey, 
            ),
          ),
          SizedBox(height: 6), 

          ]
        )
      ),
    ); 
  }
}