import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:handmade_store_app/models/product.dart';
import 'package:handmade_store_app/providers/providers.dart';
import 'package:handmade_store_app/screens/home_screen.dart';
import 'package:material_ui/material_ui.dart';

Widget _app(Future<List<Product>> Function() load) {
  return ProviderScope(
    retry: (_, _) => null,
    overrides: [productsProvider.overrideWith((ref) => load())],
    child: const MaterialApp(home: HomeScreen()),
  );
}

void main() {
  testWidgets('shows a loader while products load', (tester) async {
    final completer = Completer<List<Product>>();
    await tester.pumpWidget(_app(() => completer.future));

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows an error message if loading fails', (tester) async {
    await tester.pumpWidget(_app(() => Future.error(Exception('no internet'))));
    await tester.pump();

    expect(find.text('Could not load products.'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);
  });

  testWidgets('shows products when loaded', (tester) async {
    await tester.pumpWidget(_app(() async => const [
          Product(
            id: 1,
            title: 'Clay Mug',
            description: '',
            price: 12,
            thumbnail: '',
            category: 'kitchen',
          ),
        ]));
    await tester.pump();

    expect(find.text('Clay Mug'), findsOneWidget);
    expect(find.text('\$12.00'), findsOneWidget);
  });
}
