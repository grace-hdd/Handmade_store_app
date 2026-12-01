import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import '../providers/providers.dart';

class ProductDetailScreen extends ConsumerWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider).value ?? const [];
    final isFavorite = favorites.any((p) => p.id == product.id);

    Future<void> toggleFavorite() async {
      final user = ref.read(authStateProvider).value;
      if (user == null) return;
      final service = ref.read(firestoreServiceProvider);
      if (isFavorite) {
        await service.removeFavorite(user.uid, product.id);
      } else {
        await service.addFavorite(user.uid, product);
      }
    }

    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Image.network(product.thumbnail,
              height: 250,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const Icon(Icons.image, size: 120)),
          const SizedBox(height: 16),
          Text(product.title, style: Theme.of(context).textTheme.headlineSmall),
          Text(product.category),
          const SizedBox(height: 8),
          Text('\$${product.price.toStringAsFixed(2)}',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          Text(product.description),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: toggleFavorite,
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            label: Text(isFavorite ? 'Remove from favorites' : 'Add to favorites'),
          ),
        ],
      ),
    );
  }
}
