import 'package:flutter/material.dart';
import 'package:login_page_app/common/const/colors.dart';

class CustomTextFormField extends StatelessWidget {
  final String? hintText; // main.dart dan olinadi
  final String? errorText; // main.dart dan olinadi
  final bool obscureText; // bullarni pastda ishatish uchun yani type bergan holda, aks holda pastni o'zida ham bersak bo'ladi.
  final bool autofocus;
  final ValueChanged<String>? onChanged;
  

  const CustomTextFormField({this.hintText, this.errorText, this.obscureText=false, this.autofocus=false, this.onChanged, key});

  @override
  Widget build(BuildContext context) {
    final baseBorder = OutlineInputBorder(
      borderSide: BorderSide(color: INPUT_BORDER_COLOR, width: 1),
      borderRadius: BorderRadius.circular(8),
    );

    return TextFormField(
      cursorColor: PRIMARY_COLOR, // const.dart ichidan keliyapti
      obscureText: obscureText, // parol kiritiladigan joylarda text ni yashirish uchun
      autofocus: autofocus, // autofocus: true bo'lsa klaviatura ochiladi false bo'lsa ochilmaydi
      onChanged: onChanged,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.all(20),
        hintText: hintText, // tepadan oliyapti // placeholder bilan birxil
        // errorText: errorText, // tepadan oliyapti
        hintStyle: TextStyle(fontSize: 14, color: BODY_TEXT_COLOR),
        fillColor: INPUT_BG_COLOR,
        filled:
            true, // true -> background color berish false -> background color bermaslik
        // border barcha  input holatlari uchun bir xil bo'ladi
        border: baseBorder,
        focusedBorder: baseBorder.copyWith(
          borderSide: BorderSide(color: PRIMARY_COLOR, width: 1.5),
        ), // inputga fokuslanganda
      ),
      // input
    );
  }
}
