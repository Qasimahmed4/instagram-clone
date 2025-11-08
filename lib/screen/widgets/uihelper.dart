import 'package:flutter/material.dart';

class uihelper {
  static CustomText({
    required String text,
    required double size,
    required FontWeight,
    required Color color,
  }) {
    return Text(
      text,
      style: TextStyle(fontSize: size, fontWeight: FontWeight, color: color),
    );
  }

  static CustomTextButton({
    required String text,
    required VoidCallback callback,
  }) {
    return TextButton(
      onPressed: () {
        callback();
      },
      child: Text(
        text,
        style: TextStyle(fontSize: 16, color: Color(0XFF3797EF)),
      ),
    );
  }

  static CustomButton1({
    required String text,
    required VoidCallback callback,
    required String buttonname,
  }) {
    return SizedBox(
      height: 47,
      width: 342,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0XFF3797EF),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
        ),
        onPressed: () {
          callback();
        },
        child: Text(
          buttonname,
          style: TextStyle(fontSize: 16, color: Colors.white),
        ),
      ),
    );
  }

  static CustomTextField2({
    required TextEditingController controller,
    required String text,
    required bool tohide,
    required TextInputType textinputtype,
    Border? border,
  }) {
    return Container(
      height: 55,
      width: 342,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: Colors.grey.shade700),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 8),
        child: TextField(
          controller: controller,
          obscureText: tohide,
          keyboardType: textinputtype,
          decoration: InputDecoration(
            hintText: text,
            hintStyle: TextStyle(fontWeight: FontWeight.normal, fontSize: 16),
            border: InputBorder.none,
          ),
        ),
      ),
    );
  }

  static CustomTextField({
    required TextEditingController controller,
    required String text,
    required bool tohide,
    required TextInputType textinputtype,
  }) {
    return Container(
      height: 44,
      width: 343,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(5)),
      child: TextField(
        controller: controller,
        obscureText: tohide,
        keyboardType: textinputtype,
        decoration: InputDecoration(
          hintText: text,
          hintStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.normal,
            color: Color(0XFFFFFFFF),
          ),
        ),
      ),
    );
  }

  static CustomImage({required String imgurl}) {
    return Image.asset("assets/$imgurl");
  }
}
