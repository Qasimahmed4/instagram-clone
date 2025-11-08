import 'dart:async';

import 'package:flutter/material.dart';
import 'package:instagram_clone/screen/login/login_screen.dart';
import 'package:instagram_clone/screen/widgets/uihelper.dart';

class splash_screen extends StatefulWidget {
  const splash_screen({super.key});

  @override
  State<splash_screen> createState() => _splash_screenState();
}

class _splash_screenState extends State<splash_screen> {
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => login_screen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Image.asset("assets/image 1.png"),
            Image.asset("assets/insta.png"),
          ],
        ),
      ),
    );
  }
}
