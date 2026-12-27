import 'package:material_ui/material_ui.dart';
import 'package:vibe/core/app_colors_core.dart';
import 'package:vibe/views/login_view_page.dart';
import 'package:vibe/widgets/logo_widget.dart';
import 'package:vibe/widgets/textfield_widget.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});
  
  final _gap = const SizedBox(height: 15);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColorsCore.background,

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(25),
          child: SingleChildScrollView(
          child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            //Logo 
            LogoWidget(
              iconSize: 280,
            ),

            Text('Create an Acount', 
            style: TextStyle(
              fontSize: 25, 
              fontWeight: FontWeight.bold, 
              color: AppColorsCore.textDark, 
            ),
            ), 

            SizedBox(height: 30), 

            //full name 
            TextfieldWidget(
              hintText: 'FUllName', 
              prefixIcon: Icons.person_outline,
              ),
            
            _gap,

            //Email
            TextfieldWidget(
              hintText: 'EmailAddress', 
              prefixIcon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
              ),

              _gap, 

              //password
              TextfieldWidget(
              hintText: 'PAssword', 
              prefixIcon: Icons.lock_outline,
              isPassword: true,
              ),

             _gap, 
             
             //Confirm passwor d
             TextfieldWidget(
              hintText: 'Confirm PAssword', 
              prefixIcon: Icons.lock_outline,
              isPassword: true,
            ),
            
            const SizedBox(height: 25),

                // Register Button
                SizedBox(
                  width: double.infinity,
                  height: 50,

                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const LoginViewPage(),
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
                  child: const Text('Register'),
                  ),
                ),

                SizedBox(height: 20), 

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Already have an account?'), 

                    TextButton(onPressed: () {
                      Navigator.pop(context); 
                    }, 
                    child: Text('Log In', 
                    style: TextStyle(
                      color: AppColorsCore.accent, 
                    ),
                  ),
                ),
              ],
            ),            
          ],
        ),
      ), 
     ),
    ),
    );
  }
}