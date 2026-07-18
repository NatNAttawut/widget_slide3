import 'package:flutter/material.dart';

class ProductGridScreen extends StatelessWidget {
  ProductGridScreen({super.key});

  final List<Map<String, dynamic>> products = [
    {'name': 'Test1', 'price': 1290},
    {'name': 'Test2', 'price': 350},
    {'name': 'Test3', 'price': 890},
    {'name': 'Test4', 'price': 550},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('กริดสินค้า'),
        backgroundColor: Colors.purple.shade100,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(5),
        itemCount: products.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, 
          mainAxisSpacing: 12,
          crossAxisSpacing: 12, 
          childAspectRatio: 0.75,
        ),
        itemBuilder: (context, i) {
          final p = products[i];
          return Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Container(
                    color: Colors.purple.shade50,
                    child: const Icon(Icons.image, size: 48),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8),
                  child: Text(
                    p['name'],
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8, bottom: 8),
                  child: Text(
                    '฿${p['price']}',
                    style: const TextStyle(color: Colors.green),
                  ),
                ),
              ],
            ),
          );
        },
      ), 
    );
  }
}