import 'package:flutter/material.dart';

class Cartpage extends StatefulWidget {
  final List<Map<String, String>> items;

  const Cartpage({super.key, required this.items});

  @override
  State<Cartpage> createState() => _CartpageState();
}

class _CartpageState extends State<Cartpage> {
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
      body: widget.items.isEmpty
          ? const Center(
              child: Text("No items selected",
                  style: TextStyle(
                      fontSize: 18,
                      color: Color.fromARGB(255, 89, 112, 6),
                      fontWeight: FontWeight.bold)))
          : Padding(
              padding: const EdgeInsets.all(10),
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 10, // المسافة بين الصفوف
                  crossAxisSpacing: 10, // المسافة بين الكروت
                  childAspectRatio: 0.75, // نسبة عرض الكرت إلى ارتفاعه
                ),
                itemCount: widget.items.length,
                itemBuilder: (context, index) {
                  final item = widget.items[index];
                  return Card(
                    color: const Color.fromARGB(255, 240, 243, 230),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Container(
                            width: double.infinity,
                            height: 150,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: Colors.grey.shade200,
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.asset(
                                item["image"] ?? "",
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                children: [
                                  Text(
                                    item["title"] ?? "",
                                    style: const TextStyle(
                                      color: Color.fromARGB(255, 95, 114, 25),
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    item["sub"] ?? "",
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                        color: Colors.grey[700]),
                                  ),
                                ],
                              ),
                              Container(
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(50),
                                    color: Color.fromARGB(255, 158, 179, 84)),
                                child: IconButton(
                                  icon: const Icon(Icons.delete,
                                      color: const Color.fromARGB(
                                          255, 231, 236, 213)),
                                  onPressed: () {
                                    setState(() {
                                      widget.items.removeAt(index);
                                    });
                                  },
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
