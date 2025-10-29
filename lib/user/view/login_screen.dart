import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:login_page_app/common/component/custom_text_form_field.dart';
import 'package:login_page_app/common/const/colors.dart';
import 'package:login_page_app/common/const/data.dart';
import 'package:login_page_app/common/view/root_tab.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  
  String username = "";
  String password = "";

  @override
  Widget build(BuildContext context) {
    final dio = Dio();
    final size = MediaQuery.of(context).size;


    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          // Keyboard chiqsa scroll qilish uchun
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _Title(),
                SizedBox(height: 8),
                _SubTitle(),
                SizedBox(height: 16),

                // Logo
                Image.asset(
                  "asset/img/misc/logo.png",
                  width: size.width * 0.5, // ekran width 50%
                  height: size.width * 0.5, // square (kvadrat) shaklda
                  fit: BoxFit.contain, // rasm o‘lchamiga moslashadi
                ),
                SizedBox(height: 24),

                CustomTextFormField(
                  hintText: "이메일을 입력해주세요.",
                  onChanged: (String value) {
                    username = value;
                    print(value);
                  },
                ),
                SizedBox(height: 16),
                CustomTextFormField(
                  hintText: "비밀번호를 입력해주세요.",
                  onChanged: (String value) {
                    password = value;

                    print(value); // onChangeda har bitta kiritilgan so'z
                  },
                  obscureText: true,
                ),
                SizedBox(height: 24),

                ElevatedButton(
                  onPressed: () async {
                    // id va password
                    final rawString = "$username:$password";

                    Codec<String, String> stringToBase64 = utf8.fuse(
                      base64,
                    ); //. base64 ga encode qilish yani -> dXNlcjpwYXNzd29yZA== qilish
                    String token = stringToBase64.encode(rawString);

                    print(rawString);
                    final resp = await dio.post(
                      "http://$ip/auth/login",
                      options: Options(
                        headers: {"authorization": "Basic $token"},
                      ),
                    );

                    final refreshToken = resp.data["refreshToken"];
                    final accessToken = resp.data["accessToken"];

                    await storage.write(
                      key: REFRESH_TOKEN_KEY,
                      value: refreshToken,
                    );
                    await storage.write(
                      key: ACCESS_TOKEN_KEY,
                      value: accessToken,
                    );

                    Navigator.of(
                      context,
                    ).push(MaterialPageRoute(builder: (_) => RootTab()));

                    print(resp.data);
                  },
                  child: Text("로그인"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: PRIMARY_COLOR,
                    minimumSize: Size(double.infinity, 50), // full width button
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                SizedBox(height: 8),
                TextButton(onPressed: () async {}, child: Text("회원가입")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Title extends StatelessWidget {
  const _Title({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "환영합니다!",
      style: TextStyle(
        fontSize: 34,
        fontWeight: FontWeight.w500,
        color: Colors.black,
      ),
    );
  }
}

class _SubTitle extends StatelessWidget {
  const _SubTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      "이메일과 비밀번호를 입력해서 로그인 해주세요! \n오늘도 성공적인 주문이 되길...!",
      textAlign: TextAlign.center,
      style: TextStyle(fontSize: 16, color: BODY_TEXT_COLOR),
    );
  }
}
