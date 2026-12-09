
import 'package:flutter/material.dart';
import 'package:vibe/core/app_colors_core.dart';
import 'package:vibe/views/dashboard_page.dart';
import 'package:vibe/views/signup_page.dart';
import 'package:vibe/widgets/textfield_widget.dart';

class LoginViewPage extends StatelessWidget {
  const LoginViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorsCore.background,

      body: SafeArea(
        child: Padding(padding: const EdgeInsets.all(25),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Icon(
                Icons.local_florist, 
                size: 75, 
                color: AppColorsCore.accent,
              ),
              Text('Vibe', 
              style: TextStyle(
                fontSize: 40, 
                fontWeight: FontWeight.bold,
                color:AppColorsCore.textDark, 
              ), 
              ),
              SizedBox(height: 40), 

              //Email fiekld
              TextfieldWidget(
                hintText: 'Email Address',
               prefixIcon: Icons.email_outlined, 
               keyboardType: TextInputType.emailAddress,
               ), 

              SizedBox(height: 15), 

              //Password Field
              TextfieldWidget(
                hintText: 'Password',
               prefixIcon: Icons.lock_outline, 
               isPassword: true,
               ), 
               
              //Forget PAssword 
              Align(
                alignment: Alignment.centerRight,

                child: TextButton(
                  onPressed: () {},

                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(
                      color: AppColorsCore.accent,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 15), 
              //Login BVuttom 
              SizedBox(
                width: double.infinity,
                height: 50,

                child: ElevatedButton(
                  onPressed: () {

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DashboardPage(),
                      ),
                    );

                  },
                    style: ElevatedButton.styleFrom(
                    backgroundColor: AppColorsCore.button,
                    foregroundColor: AppColorsCore.textDark,
                    elevation: 0,

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Text('Log In', 
                  style: TextStyle(
                    fontWeight: FontWeight.bold, 
                    fontSize: 16,
                  ),
                  ),
                ),
              ), 

              SizedBox(height: 25), 

              //REGISTER LINK 
              Row(
                mainAxisAlignment: MainAxisAlignment.center, 
                children: [
                  Text('Dont have an Account? ', 
                  style: TextStyle(
                    color: AppColorsCore.textGrey,
                  ),
                  ), 
                  TextButton(
                    onPressed: () {

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignupPage(),
                        ),
                      );

                    }, child: Text('Register', 
                    style: TextStyle(
                      color:AppColorsCore.accent,
                    ),
                  ),
                ),     
              ],
            ),
           ],
          ),
        ),
      ),
    );
  }
}