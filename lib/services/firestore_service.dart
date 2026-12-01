import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/app_user.dart';
import '../models/chat_message.dart';
import '../models/product.dart';

/// Reads and writes app data in Firestore.
class FirestoreService {
  final FirebaseFirestore _db;

  FirestoreService(this._db);

  Future<void> saveUser(AppUser user) {
    return _db
        .collection('users')
        .doc(user.uid)
        .set(user.toMap(), SetOptions(merge: true));
  }

  // ---- Favorites (saved per user) ----

  CollectionReference<Map<String, dynamic>> _favorites(String uid) =>
      _db.collection('users').doc(uid).collection('favorites');

  Stream<List<Product>> favorites(String uid) {
    return _favorites(uid).snapshots().map((snap) =>
        snap.docs.map((doc) => Product.fromJson(doc.data())).toList());
  }

  Future<void> addFavorite(String uid, Product product) {
    return _favorites(uid).doc(product.id.toString()).set(product.toJson());
  }

  Future<void> removeFavorite(String uid, int productId) {
    return _favorites(uid).doc(productId.toString()).delete();
  }

  // ---- Live community chat (shared by everyone) ----

  Stream<List<ChatMessage>> chatMessages() {
    return _db
        .collection('chat')
        .orderBy('createdAt', descending: true)
        .limit(100)
        .snapshots()
        .map((snap) => snap.docs
            .map((doc) => ChatMessage.fromMap(doc.id, doc.data()))
            .toList());
  }

  Future<void> sendMessage(ChatMessage message) {
    return _db.collection('chat').add({
      ...message.toMap(),
      'createdAt': FieldValue.serverTimestamp(),
    });
  }
}
