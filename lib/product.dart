import 'package:finalproject/singleitem.dart';
import 'package:flutter/material.dart';

class Pro extends StatefulWidget {
  const Pro({super.key, required this.selectedItems});
  final List<Map<String, String>> selectedItems;

  @override
  State<Pro> createState() => _ProState();
}

class _ProState extends State<Pro> {
  final List<Map<String, String>> product = [
    {"image": "images/bed33.jpg", "title": "Single Sofa", "sub": "200\$"},
    {"image": "images/bed43.jpg", "title": "Drawer", "sub": "120\$"},
    {"image": "images/bed51.jpg", "title": "Mirror", "sub": "90\$"},
    {"image": "images/bed66.jpg", "title": "Lamp", "sub": "50\$"},
    {
      "image": "images/D1.jpg",
      "title": "Dining table and chairs",
      "sub": "300\$"
    },
    {"image": "images/D41.jpg", "title": "Chairs", "sub": "60\$"},
    {"image": "images/D64.jpg", "title": "Flower", "sub": "20\$"},
    {"image": "images/O33.jpg", "title": "Lamp", "sub": "40\$"},
    {"image": "images/outdoor.jpg", "title": "Outdoor", "sub": "400\$"},
    {"image": "images/homeoffice.jpg", "title": "Office", "sub": "130\$"},
  ];
  bool isInCart(Map<String, String> item) {
    return widget.selectedItems
        .any((element) => element["image"] == item["image"]);
  }

  void toCart(Map<String, String> item) {
    setState(() {
      if (isInCart(item)) {
        widget.selectedItems
            .removeWhere((element) => element["image"] == item["image"]);
      } else {
        widget.selectedItems.add(item);
      }
    });
  }

  // قائمة لتخزين البيانات المرسلة
  final List<Map<String, String>> selectedItems = [];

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
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              children: [
                ListView.builder(
                  itemCount: product.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, i) {
                    final item = product[i];
                    final imagePath = item["image"] ?? "";
                    final title = item["title"] ?? "";
                    final sub = item["sub"] ?? "";

                    return InkWell(
                      onTap: () {
                        Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => Singlepro(
                                  data: product[i],
                                )));
                      },
                      child: Card(
                        color: const Color.fromARGB(255, 245, 248, 237),
                        margin: const EdgeInsets.symmetric(vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            children: [
                              Container(
                                width: 120,
                                height: 120,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: Colors.grey.shade200,
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Image.asset(
                                    imagePath,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      title,
                                      style: const TextStyle(
                                        color: Color.fromARGB(255, 95, 114, 25),
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      sub,
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.grey[700],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () => toCart(item),
                                icon: Icon(
                                  isInCart(item)
                                      ? Icons.shopping_cart_sharp
                                      : Icons.shopping_cart_outlined,
                                  color: isInCart(item)
                                      ? const Color.fromARGB(255, 89, 112, 6)
                                      : null,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
