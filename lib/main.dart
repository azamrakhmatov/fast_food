import 'package:flutter/material.dart';
import 'package:login_page_app/common/view/splash_screen.dart';

void main() {
  runApp(
    _App()
  );
}


class _App extends StatelessWidget {
  const _App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // theme: ThemeData(
      //   fontFamily: "NotoSans", // yamlda font style beriyapmiz
      // ),
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}





