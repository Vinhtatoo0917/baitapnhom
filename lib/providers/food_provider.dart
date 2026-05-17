import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/category.dart';
import '../models/food.dart';

class FoodProvider with ChangeNotifier {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  
  List<Category> _categories = [];
  List<Food> _foods = [];

  List<Category> get categories => _categories;
  List<Food> get foods => _foods;

  Future<void> fetchCategories() async {
    final snapshot = await _db.collection('categories').get();
    _categories = snapshot.docs
        .map((doc) => Category.fromMap(doc.id, doc.data()))
        .toList();
    notifyListeners();
  }

  Future<void> fetchFoodsByCategory(String categoryId) async {
    final snapshot = await _db
        .collection('foods')
        .where('categoryId', isEqualTo: categoryId)
        .get();
    _foods = snapshot.docs
        .map((doc) => Food.fromMap(doc.id, doc.data()))
        .toList();
    notifyListeners();
  }

  Future<void> seedData() async {
    final batch = _db.batch();

    // 1. Tạo Categories (Khớp 100% với ảnh Cuisine)
    final catMap = {
      'chinese': {
        'name': 'Chinese',
        'culture': 'chinese',
        'image': 'images/chinese.png'
      },
      'south_indian': {
        'name': 'South Indian',
        'culture': 'south-indian',
        'image': 'images/south-indian.png'
      },
      'beverages': {
        'name': 'Beverages',
        'culture': 'beverages',
        'image': 'images/beverages.png'
      },
      'north_india': {
        'name': 'North India',
        'culture': 'north-indian',
        'image': 'images/north-indian.png'
      },
      'ice_creams': {
        'name': 'Ice Creams',
        'culture': 'ice-creams',
        'image': 'images/ice-creams.png'
      },
      'pizza': {
        'name': 'Pizza',
        'culture': 'pizza',
        'image': 'images/pizza.png'
      },
    };

    catMap.forEach((id, data) {
      batch.set(_db.collection('categories').doc(id), data);
    });

    // 2. Tạo Foods mẫu
    final foods = [
      {
        'name': 'Noodles',
        'description': 'chinese',
        'price': 100,
        'categoryId': 'chinese',
        'image': 'images/chinese.png' // Sử dụng icon làm placeholder
      },
      {
        'name': 'Fajita Chicken Burrito',
        'description': 'mexican style',
        'price': 825,
        'categoryId': 'chinese',
        'image': 'images/mexican.png'
      },
      {
        'name': 'Gulab Jamun',
        'description': 'desserts',
        'price': 126,
        'categoryId': 'chinese',
        'image': 'images/desserts.png'
      },
    ];

    for (var f in foods) {
      batch.set(_db.collection('foods').doc(), f);
    }

    await batch.commit();
    await fetchCategories();
  }
}
