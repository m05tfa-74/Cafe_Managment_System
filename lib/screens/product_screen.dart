
import 'package:flutter/material.dart';

class ProductScreen extends StatelessWidget {
  final List<Map<String, dynamic>> products = [
    {'name': 'قهوة تركي', 'price': 15},
    {'name': 'كابتشينو', 'price': 20},
    {'name': 'شاي', 'price': 10},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('إدارة المنتجات')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return Card(
            margin: EdgeInsets.all(8),
            child: ListTile(
              leading: Icon(Icons.local_cafe),
              title: Text(product['name']),
              subtitle: Text('السعر: ${product['price']} ج.م'),
              trailing: Icon(Icons.edit),
            ),
          );
        },
      ),
    );
  }
}
