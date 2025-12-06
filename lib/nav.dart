import 'package:finalproject/cart.dart';
import 'package:finalproject/home.dart';
import 'package:finalproject/product.dart';
import 'package:finalproject/singleitem.dart';
import 'package:finalproject/splash.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Navpage extends StatefulWidget {
  const Navpage({super.key});

  @override
  State<Navpage> createState() => _Navpage();
}

class _Navpage extends State<Navpage> {
  int _bottomNavIndex = 0;
  final List<Map<String, String>> selectedItems = [];

  @override
  Widget build(BuildContext context) {
    List<Widget> _pages = [
      Home(),
      Pro(
        selectedItems: selectedItems,
      ),
      Cartpage(
        items: selectedItems,
      ),
    ];
    return Scaffold(
      // تغيير الصفحة حسب رقم الزر المختار
      body: _pages[_bottomNavIndex],

      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Color.fromARGB(255, 231, 236, 213),
        backgroundColor: const Color.fromARGB(255, 144, 160, 85),
        currentIndex: _bottomNavIndex,
        onTap: (value) {
          setState(() {
            _bottomNavIndex = value;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shop),
            label: "Products",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Cart",
          ),
        ],
      ),
    );
  }
}
