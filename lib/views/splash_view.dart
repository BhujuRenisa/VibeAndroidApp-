import 'package:flutter/material.dart';
import 'package:vibe/core/app_colors_core.dart';
import 'package:vibe/views/login_view_page.dart';
import 'package:vibe/views/onboarding_view.dart';
import 'package:vibe/widgets/logo_widget.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override

  void initState(){
    super.initState(); 
    Future.delayed(Duration(seconds: 3),(){
      if (!mounted) return; 

      Navigator.pushReplacement(context, 
      MaterialPageRoute(builder: (context) => OnboardingView(), 
      ), 
      ); 
    } ); 
  }
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorsCore.background,

      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            LogoWidget(iconSize :510), 
            SizedBox(height:52), 

          //   Text('Vibe', 
          //   style: TextStyle(
          //     fontSize: 40, 
          //     fontWeight: FontWeight.bold, 
          //     color: AppColorsCore.textDark,
          //   ),
          // ),
          // SizedBox(height: 8), 
          // Text('Real People. Better Connections. ', 
          // style: TextStyle(
          //   fontSize: 14, 
          //   color: AppColorsCore.textGrey, 
          // ), 
          // ), 
          ],
        )
      )
    );
  }
}