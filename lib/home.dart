import 'package:finalproject/product.dart';
import 'package:finalproject/singleitem.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> images = [
    "images/bed33.jpg",
    "images/D64.jpg",
    "images/bed51.jpg",
    "images/bed43.jpg",
    "images/bed66.jpg",
    "images/D1.jpg",
    "images/D41.jpg",
    "images/O33.jpg",
    "images/outdoor.jpg",
    "images/homeoffice.jpg",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 144, 160, 85),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.shop, color: Color.fromARGB(255, 59, 73, 8)),
            Text(
              "DreamSpace",
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 59, 73, 8)),
            ),
          ],
        ),
        centerTitle: true,
        automaticallyImplyLeading: true,
        actions: [
          PopupMenuButton(
              itemBuilder: (context) => [
                    PopupMenuItem(
                        child: Text("Dev.Faten",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color.fromARGB(255, 89, 112, 6),
                            )))
                  ])
        ],
      ),
      drawer: Drawer(
        backgroundColor: Color.fromARGB(255, 231, 236, 213),
        child: ListView(
          children: [
            DrawerHeader(
              decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 255, 255, 255)),
              child: Column(
                children: [
                  Image.asset(
                    "images/0.png",
                    width: 100,
                    height: 100,
                  ),
                  Text(
                    "DreamSpace",
                    style: TextStyle(
                        color: Color.fromARGB(255, 89, 112, 6),
                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  )
                ],
              ),
            ),
            ListTile(
              onTap: () {
                Navigator.pushReplacementNamed(context, '/about');
              },
              leading: Icon(
                Icons.help,
                color: Color.fromARGB(255, 89, 112, 6),
              ),
              title: Text(
                "About",
                style: TextStyle(
                    color: Color.fromARGB(255, 89, 112, 6),
                    fontWeight: FontWeight.bold,
                    fontSize: 18),
              ),
            ),
            Divider(
              color: Color.fromARGB(255, 89, 112, 6),
            ),
            ListTile(
              onTap: () {
                Navigator.pushReplacementNamed(context, '/login');
              },
              leading: Icon(
                Icons.exit_to_app_rounded,
                color: Color.fromARGB(255, 89, 112, 6),
              ),
              title: Text(
                "Sign Out",
                style: TextStyle(
                    color: Color.fromARGB(255, 89, 112, 6),
                    fontWeight: FontWeight.bold,
                    fontSize: 18),
              ),
            ),
            Divider(
              color: Color.fromARGB(255, 89, 112, 6),
            ),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: Color.fromARGB(255, 231, 236, 213),
                      borderRadius: BorderRadius.circular(20)),
                  margin: EdgeInsets.all(10),
                  child: Center(
                    child: Text(
                      "  New Product",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 89, 112, 6),
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(right: 20, bottom: 20),
                      width: 190,
                      height: 290,
                      decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(25)),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(25),
                        child: Image.asset(
                          "images/O43.jpg",
                          fit: BoxFit.fitHeight,
                          width: 30,
                          height: 30,
                        ),
                      ),
                    ),
                    Column(
                      children: [
                        Container(
                          margin: const EdgeInsets.only(top: 10, bottom: 20),
                          width: 140,
                          height: 130,
                          decoration: BoxDecoration(
                            color: Colors.black,
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(25),
                            child: Image.asset(
                              "images/D16.jpg",
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        Container(
                          margin: const EdgeInsets.only(top: 10, bottom: 30),
                          width: 140,
                          height: 130,
                          decoration: BoxDecoration(
                              color: Colors.black,
                              borderRadius: BorderRadius.circular(25)),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(25),
                            child: Image.asset(
                              "images/bed5.jpg",
                              fit: BoxFit.fill,
                              width: 30,
                              height: 30,
                            ),
                          ),
                        )
                      ],
                    )
                  ],
                ),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: Color.fromARGB(255, 231, 236, 213),
                      borderRadius: BorderRadius.circular(20)),
                  margin: EdgeInsets.all(10),
                  child: Center(
                    child: Text(
                      "All Product",
                      style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 89, 112, 6)),
                    ),
                  ),
                ),
                SizedBox(
                  height: 150,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: images.length,
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    itemBuilder: (context, index) {
                      return Container(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 10),
                        width: 130,
                        height: 130,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(25),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(25),
                          child: Image.asset(
                            images[index],
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
