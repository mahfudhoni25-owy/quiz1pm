import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProductGridPage(),
    );
  }
}

class ProductGridPage extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {
      "name": "Kopi Hitam",
      "price": "Rp 15.000",
      "icon": Icons.local_cafe,
    },
    {
      "name": "Teh Hijau",
      "price": "Rp 12.000",
      "icon": Icons.emoji_food_beverage,
    },
    {
      "name": "Coklat Panas",
      "price": "Rp 18.000",
      "icon": Icons.coffee,
    },
    {
      "name": "Es Lemon",
      "price": "Rp 10.000",
      "icon": Icons.local_drink,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Daftar Produk"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,           // minimal 2 kolom
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.8,       // menjaga proporsi item
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final item = products[index];

            return InkWell(
              onTap: () {
                print("Klik: ${item['name']}");
              },
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 6,
                      offset: Offset(0, 4),
                    )
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      item['icon'],
                      size: 60,
                      color: Colors.brown,
                    ),
                    SizedBox(height: 10),
                    Text(
                      item['name'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      item['price'],
                      style: TextStyle(
                        color: Colors.green[700],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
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
