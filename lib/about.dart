import 'package:flutter/material.dart';

class Aboutpage extends StatelessWidget {
  const Aboutpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Center(
            child: Container(
              margin: EdgeInsets.only(top: 250),
              width: double.infinity,
              child: Image.asset(
                "images/0.png",
                width: 200,
                height: 200,
              ),
            ),
          ),
          Text(
            "Final project",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 89, 112, 6),
                fontSize: 25),
          ),
          Text(
            "Dev.Faten",
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 89, 112, 6),
                fontSize: 20),
          ),
          IconButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/Nav');
              },
              icon: Icon(
                Icons.home,
                color: Color.fromARGB(255, 89, 112, 6),
                size: 50,
              ))
        ],
      ),
    );
  }
}
