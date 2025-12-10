// File: lib/pages/home.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:provider/provider.dart';

import '../models/menu_item.dart';
import '/pages/detail.dart';
import '../service/auth_services.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  // DEFAULT MENU
  List<MenuItemModel> get defaultMenus => [
        MenuItemModel(
          id: "1",
          name: "Cappuccino",
          description: "Kopi dengan susu steamed dan foam lembut.",
          price: 28000,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTOOJgntEe7ivYrOxElwnOfoFMbCGlOvEjasw&s",
        ),
        MenuItemModel(
          id: "2",
          name: "Latte",
          description: "Kopi espresso dicampur susu creamy.",
          price: 25000,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3fGm6VkKhLBLhqO53AGZZIMYiFsACD95AmA&s",
        ),
        MenuItemModel(
          id: "3",
          name: "Americano",
          description: "Espresso + air panas dengan rasa kuat.",
          price: 20000,
          imageUrl:
              "https://static.promediateknologi.id/crop/0x0:0x0/0x0/webp/photo/p2/222/2025/12/02/c2b52d3e-9743-4222-99bf-a7679959cd31-2-932484052.jpeg",
        ),
        MenuItemModel(
          id: "4",
          name: "Matcha Latte",
          description: "Teh matcha Jepang dengan susu creamy.",
          price: 30000,
          imageUrl:
              "https://aprikamatcha.com/cdn/shop/articles/20250815021705-featured_image_f04f5f65-4e63-4fea-bddc-fa7a9a7e0905.webp?v=1755224242&width=1600",
        ),
        MenuItemModel(
          id: "5",
          name: "Croissant",
          description: "Pastry lembut yang cocok dengan kopi.",
          price: 15000,
          imageUrl:
              "https://asset.kompas.com/crops/uoqwl3T0KYsDDkGMoAtu2jcP5II=/122x81:938x625/1200x800/data/photo/2021/01/29/60138ef6e04fd.jpg",
        ),
        MenuItemModel(
          id: "6",
          name: "Strawberry Cheese Cake",
          description: "Dessert lembut dengan rasa manis segar.",
          price: 15000,
          imageUrl:
              "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRc8PhjeuJaxebmCBmh5mZrO4vEYOz9wGBweA&s",
        ),
      ];

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthService>(context, listen: false);

    // 🎨 Warna Grey Theme
    final greyBg = const Color(0xFFE5E5E5);
    final greyCard = const Color(0xFFF0F0F0);
    final greyAppBar = const Color(0xFF424242);

    return Scaffold(
      backgroundColor: greyBg,
      appBar: AppBar(
        backgroundColor: greyAppBar,
        title: const Text('Café Menu', style: TextStyle(color: Colors.white)),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () async {
              try {
                await auth.signOut();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Logout berhasil'),
                      duration: Duration(seconds: 1),
                    ),
                  );
                  Navigator.pushReplacementNamed(context, '/login');
                }
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Logout gagal: $e')),
                );
              }
            },
          ),
        ],
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('menus').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return const Center(child: Text('Error loading menus'));
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;
          final menuList = docs.isEmpty
              ? defaultMenus
              : docs
                  .map((doc) => MenuItemModel.fromMap(
                        doc.id,
                        doc.data() as Map<String, dynamic>,
                      ))
                  .toList();

          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: menuList.length,
            itemBuilder: (context, index) {
              final menu = menuList[index];

              return GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailPage(item: menu),
                  ),
                ),
                child: Card(
                  elevation: 2,
                  color: greyCard, // 🎨 CARD ABU
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.horizontal(
                          left: Radius.circular(16),
                        ),
                        child: Image.network(
                          menu.imageUrl,
                          width: 110,
                          height: 100,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            width: 110,
                            height: 100,
                            color: Colors.grey[300],
                            child: const Icon(Icons.coffee, size: 40),
                          ),
                        ),
                      ),

                      // CONTENT
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                menu.name,
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                "Rp ${menu.price.toStringAsFixed(0)}",
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                menu.description,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
