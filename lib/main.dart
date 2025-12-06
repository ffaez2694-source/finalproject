import 'package:finalproject/about.dart';
import 'package:finalproject/cart.dart';
import 'package:finalproject/home.dart';
import 'package:finalproject/login.dart';
import 'package:finalproject/nav.dart';
import 'package:finalproject/product.dart';
import 'package:finalproject/signup.dart';
import 'package:finalproject/splash.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        debugShowCheckedModeBanner: false,
        initialRoute: '/splash',
        routes: {
          '/Nav': (context) => Navpage(),
          '/splash': (context) => Splashpage(),
          '/home': (context) => Home(),
          '/login': (context) => Login(),
          '/about': (context) => Aboutpage(),
        });
  }
}
