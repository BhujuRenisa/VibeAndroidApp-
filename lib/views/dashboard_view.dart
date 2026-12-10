import 'package:flutter/material.dart';
import 'package:vibe/core/app_colors_core.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorsCore.background,

      appBar: AppBar(
        title: Text('Discover'),
        centerTitle: true,
        backgroundColor: AppColorsCore.background,
        foregroundColor: AppColorsCore.textDark,
        elevation: 0,
      ),
    ); 
  }
}