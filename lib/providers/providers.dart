import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/chat_message.dart';
import '../models/product.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../services/product_api.dart';

final productApiProvider = Provider<ProductApi>((ref) => ProductApi());

/// Products loaded from the internet.
final productsProvider = FutureProvider<List<Product>>((ref) {
  return ref.watch(productApiProvider).fetchProducts();
});

final firestoreServiceProvider = Provider<FirestoreService>(
  (ref) => FirestoreService(FirebaseFirestore.instance),
);

final authServiceProvider = Provider<AuthService>(
  (ref) => AuthService(FirebaseAuth.instance, ref.watch(firestoreServiceProvider)),
);

/// The currently signed-in Firebase user (null when signed out).
final authStateProvider = StreamProvider<User?>((ref) {
  return ref.watch(authServiceProvider).authStateChanges();
});

/// The signed-in user's favorite products, saved in Firestore.
final favoritesProvider = StreamProvider<List<Product>>((ref) {
  final user = ref.watch(authStateProvider).value;
  if (user == null) return Stream.value(const []);
  return ref.watch(firestoreServiceProvider).favorites(user.uid);
});

/// Live chat messages shared by everyone.
final chatMessagesProvider = StreamProvider<List<ChatMessage>>((ref) {
  return ref.watch(firestoreServiceProvider).chatMessages();
});
