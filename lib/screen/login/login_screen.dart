import 'package:flutter/material.dart';
import 'package:instagram_clone/screen/signup%20screen/signup.dart';
import 'package:instagram_clone/screen/widgets/uihelper.dart';

class login_screen extends StatelessWidget {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("assets/insta.png"),

            // email textfield
            SizedBox(height: 20),
            uihelper.CustomTextField2(
              controller: TextEditingController(),
              text: 'Email',
              tohide: false,
              textinputtype: TextInputType.numberWithOptions(),
            ),

            // password textfield
            SizedBox(height: 12),
            uihelper.CustomTextField2(
              controller: passwordController,
              text: 'Password',
              tohide: false,
              textinputtype: TextInputType.number,
            ),

            //  forget password text
            SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Padding(
                  padding: EdgeInsetsGeometry.only(right: 12),
                  child: uihelper.CustomTextButton(
                    text: 'Forget password?',
                    callback: () {},
                  ),
                ),
              ],
            ),

            //login btn
            SizedBox(height: 12),
            uihelper.CustomButton1(
              text: '',
              callback: () {},
              buttonname: 'Login',
            ),

            // login with facebook
            SizedBox(height: 25),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                uihelper.CustomImage(imgurl: "Shape.png"),
                SizedBox(width: 12),
                uihelper.CustomText(
                  color: Colors.white,
                  text: 'Log in with Facebook',
                  size: 12,
                  FontWeight: FontWeight.normal,
                ),
              ],
            ),

            // or text
            SizedBox(height: 25),
            uihelper.CustomText(
              text: 'Or',
              color: Colors.white,
              size: 12,
              FontWeight: FontWeight.normal,
            ),
            SizedBox(height: 15),

            // dont have an account
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                uihelper.CustomText(
                  text: 'Don`t have an account?  ',
                  size: 12,
                  FontWeight: FontWeight.normal,
                  color: Colors.white,
                ),

                // Signup btn
                uihelper.CustomTextButton(
                  text: 'Sign up',
                  callback: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => signup()),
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
