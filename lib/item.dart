import 'package:cloud_firestore/cloud_firestore.dart';

class Item {
  final String? id;
  final String name;
  final int quantity;
  final double price;
  final String category;
  final DateTime createdAt;

  Item({
    this.id,
    required this.name,
    required this.quantity,
    required this.price,
    required this.category,
    required this.createdAt,
  });

  // Convert Item object to a Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'quantity': quantity,
      'price': price,
      'category': category,
      'createdAt': Timestamp.fromDate(createdAt),
    };
  }

  // Create an Item object from a Firestore document
  factory Item.fromMap(Map<String, dynamic> map, {String? id}) {
    return Item(
      id: id ?? map['id'],
      name: map['name'] as String,
      quantity: map['quantity'] as int,
      price: (map['price'] as num).toDouble(),
      category: map['category'] as String,
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }

  // Optional: Add a toString method for debugging
  @override
  String toString() {
    return 'Item(id: $id, name: $name, quantity: $quantity, price: $price, category: $category, createdAt: $createdAt)';
  }
}
