import 'package:flutter/material.dart';
import 'package:instagram_clone/screen/login/login_screen.dart';
import 'package:instagram_clone/screen/widgets/uihelper.dart';

class signup extends StatelessWidget {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController usernameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            uihelper.CustomImage(imgurl: "insta.png"),
            SizedBox(height: 20),

            uihelper.CustomText(
              text: 'Create an account',
              size: 12,
              FontWeight: FontWeight.normal,
              color: Colors.white,
            ),
            SizedBox(height: 12),
            uihelper.CustomTextField2(
              controller: emailController,
              text: 'User name',
              tohide: false,
              textinputtype: TextInputType.emailAddress,
            ),

            SizedBox(height: 20),
            uihelper.CustomTextField2(
              controller: emailController,
              text: 'Email',
              tohide: false,
              textinputtype: TextInputType.emailAddress,
            ),
            SizedBox(height: 20),
            uihelper.CustomTextField2(
              controller: emailController,
              text: 'Password',
              tohide: false,
              textinputtype: TextInputType.emailAddress,
            ),
            SizedBox(height: 20),
            uihelper.CustomButton1(
              text: '',
              callback: () {},
              buttonname: 'Sign Up',
            ),
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                uihelper.CustomText(
                  text: 'Already have an account?',
                  size: 12,
                  FontWeight: FontWeight.normal,
                  color: Colors.grey,
                ),
                uihelper.CustomTextButton(
                  text: 'Sign in',
                  callback: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => login_screen()),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
