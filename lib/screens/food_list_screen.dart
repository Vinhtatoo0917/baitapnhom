import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/category.dart';
import '../providers/food_provider.dart';
import '../providers/cart_provider.dart';
import '../providers/auth_provider.dart';
import 'food_detail_screen.dart';

class FoodListScreen extends StatefulWidget {
  final Category category;
  const FoodListScreen({super.key, required this.category});

  @override
  State<FoodListScreen> createState() => _FoodListScreenState();
}

class _FoodListScreenState extends State<FoodListScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => Provider.of<FoodProvider>(context, listen: false)
        .fetchFoodsByCategory(widget.category.id));
  }

  @override
  Widget build(BuildContext context) {
    final foodProvider = Provider.of<FoodProvider>(context);
    final cart = Provider.of<CartProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.grey.shade50,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(widget.category.name, style: const TextStyle(color: Color(0xFFC62828))),
        centerTitle: true,
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart, color: Colors.grey),
                onPressed: () => Navigator.pushNamed(context, '/cart'),
              ),
              Positioned(
                right: 6,
                top: 6,
                child: CircleAvatar(
                  radius: 8,
                  backgroundColor: Colors.grey,
                  child: Text('${cart.itemCount}', style: const TextStyle(fontSize: 10, color: Colors.white)),
                ),
              ),
            ],
          ),
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.grey),
            onPressed: () => Provider.of<AuthProvider>(context, listen: false).signOut(),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(widget.category.name, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFFC62828))),
                  const Text('Block 12', style: TextStyle(color: Colors.orange, fontSize: 18)),
                  const SizedBox(height: 20),
                  const Center(child: Text('Menu', style: TextStyle(color: Color(0xFFC62828), fontSize: 22, fontWeight: FontWeight.bold))),
                ],
              ),
            ),
            foodProvider.foods.isEmpty
                ? const Center(child: Padding(padding: EdgeInsets.all(40), child: Text('Đang tải món ăn...')))
                : ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.all(16),
                    itemCount: foodProvider.foods.length,
                    itemBuilder: (ctx, i) {
                      final food = foodProvider.foods[i];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 20),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Container(
                                height: 100,
                                width: 100,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(color: const Color(0xFF3949AB), width: 2),
                                ),
                                child: const Icon(Icons.restaurant, color: Color(0xFF3949AB), size: 50),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 20),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(food.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFC62828))),
                                      Text(widget.category.culture, style: const TextStyle(color: Colors.orange)),
                                    ],
                                  ),
                                  Text('₹ ${food.price.toStringAsFixed(0)}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFFC62828))),
                                ],
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                cart.addItem(food);
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Đã thêm ${food.name}!')));
                              },
                              child: const Text('ADD TO CART', style: TextStyle(color: Colors.blue, fontWeight: FontWeight.bold)),
                            ),
                            const SizedBox(height: 10),
                          ],
                        ),
                      );
                    },
                  ),
          ],
        ),
      ),
    );
  }
}
