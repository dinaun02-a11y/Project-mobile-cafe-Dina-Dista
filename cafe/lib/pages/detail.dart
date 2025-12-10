import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/menu_item.dart';
import '../provider/cart_provider.dart';

class DetailPage extends StatelessWidget {
  final MenuItemModel item;
  const DetailPage({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: SingleChildScrollView(
        child: Column(
          children: [
            if (item.imageUrl.isNotEmpty)
              Image.network(item.imageUrl, height: 100, width: double.infinity, fit: BoxFit.cover),
            const SizedBox(height: 12),
            Text(item.name, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text('Rp ${item.price}', style: const TextStyle(fontSize: 18)),
            Padding(padding: const EdgeInsets.all(12.0), child: Text(item.description)),
            ElevatedButton(
              onPressed: () {
                cart.add(item);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${item.name} added to cart')));
              },
              child: const Text('Tambah ke Keranjang'),
            )
          ],
        ),
      ),
    );
  }
}
