import 'package:flutter/material.dart';
import '../models/menu_item.dart';

class MenuCard extends StatelessWidget {
  final MenuItemModel item;
  const MenuCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Row(
        children: [
          if (item.imageUrl.isNotEmpty)
            Image.network(item.imageUrl, width: 100, height: 80, fit: BoxFit.cover),
          const SizedBox(width: 12),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(item.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              Text('Rp ${item.price}'),
              const SizedBox(height: 6),
              Text(item.description, maxLines: 2, overflow: TextOverflow.ellipsis),
            ]),
          ),
        ],
      ),
    );
  }
}
