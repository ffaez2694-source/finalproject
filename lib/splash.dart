import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Splashpage extends StatefulWidget {
  const Splashpage({super.key});

  @override
  State<Splashpage> createState() => _SplashpageState();
}

class _SplashpageState extends State<Splashpage> {
  void initState() {
    super.initState();
    checkLogin();
  }

  void checkLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? name = prefs.getString("username");
    String? password = prefs.getString("password");

    await Future.delayed(Duration(seconds: 2));

    if (name != null && password != null) {
      // سجل الدخول سابقاً
      Navigator.pushReplacementNamed(context, '/Nav');
    } else {
      // لم يسجل الدخول
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Container(
          margin: EdgeInsets.all(100),
          width: double.infinity,
          child: Image.asset(
            "images/0.png",
            width: 200,
            height: 200,
          ),
        ),
      ),
    );
  }
}
