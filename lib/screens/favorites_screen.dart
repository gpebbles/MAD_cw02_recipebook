import 'package:flutter/material.dart';
import '../models/recipe.dart';
import 'details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  static const routeName = '/favorites';

  final List<Recipe> recipes;

  const FavoritesScreen({
    super.key,
    required this.recipes,
  });

  @override
  Widget build(BuildContext context) {
    final favs = recipes.where((r) => r.isFavorite).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Favorite Recipes')),
      body: favs.isEmpty
          ? const Center(child: Text('No favorites yet.'))
          : ListView.separated(
              itemCount: favs.length,
              separatorBuilder: (_, __) => const Divider(height: 0),
              itemBuilder: (context, index) {
                final recipe = favs[index];
                return ListTile(
                  title: Text(recipe.name),
                  leading: const Icon(Icons.favorite),
                  onTap: () {
                    Navigator.pushNamed(
                      context,
                      DetailsScreen.routeName,
                      arguments: DetailsArgs(recipe: recipe),
                    );
                  },
                );
              },
            ),
    );
  }
}
