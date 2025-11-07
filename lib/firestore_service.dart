import 'package:cloud_firestore/cloud_firestore.dart';
import 'item.dart';

class FirestoreService {
  final CollectionReference _itemsCollection = 
      FirebaseFirestore.instance.collection('items');

  // Create: Add a new item
  Future<DocumentReference> addItem(Item item) async {
    return await _itemsCollection.add(item.toMap());
  }

  // Read: Get real-time stream of items
  Stream<List<Item>> getItemsStream() {
    return _itemsCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) {
        return Item.fromMap(
          doc.data() as Map<String, dynamic>,
          id: doc.id,
        );
      }).toList();
    });
  }

  // Read: Get a single item by ID
  Future<Item?> getItem(String itemId) async {
    final doc = await _itemsCollection.doc(itemId).get();
    if (!doc.exists) return null;
    
    return Item.fromMap(
      doc.data() as Map<String, dynamic>,
      id: doc.id,
    );
  }

  // Update: Modify an existing item
  Future<void> updateItem(String itemId, Item item) async {
    await _itemsCollection.doc(itemId).update(item.toMap());
  }

  // Delete: Remove an item
  Future<void> deleteItem(String itemId) async {
    await _itemsCollection.doc(itemId).delete();
  }
}
