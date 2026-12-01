import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:handmade_store_app/models/chat_message.dart';
import 'package:handmade_store_app/models/product.dart';

void main() {
  test('Product.fromJson reads all fields', () {
    final product = Product.fromJson({
      'id': 1,
      'title': 'Clay Mug',
      'description': 'Hand-made mug',
      'price': 12,
      'thumbnail': 'https://example.com/mug.png',
      'category': 'kitchen',
    });

    expect(product.id, 1);
    expect(product.title, 'Clay Mug');
    expect(product.price, 12.0);
    expect(product.category, 'kitchen');
  });

  test('Product toJson/fromJson round trip', () {
    const product = Product(
      id: 2,
      title: 'Wool Scarf',
      description: 'Knitted',
      price: 25.5,
      thumbnail: '',
      category: 'clothing',
    );
    final copy = Product.fromJson(product.toJson());
    expect(copy.id, product.id);
    expect(copy.title, product.title);
    expect(copy.price, product.price);
  });

  test('ChatMessage.fromMap converts Firestore Timestamp', () {
    final date = DateTime(2026, 1, 1, 10);
    final msg = ChatMessage.fromMap('abc', {
      'text': 'Hello',
      'senderName': 'Sara',
      'senderId': 'u1',
      'createdAt': Timestamp.fromDate(date),
    });

    expect(msg.id, 'abc');
    expect(msg.text, 'Hello');
    expect(msg.createdAt, date);
  });
}
