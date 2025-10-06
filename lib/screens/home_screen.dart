import 'package:flutter/material.dart';
import '../models/recipe.dart';
import 'details_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatelessWidget {
  final List<Recipe> recipes;
  final void Function(Recipe) onToggleFavorite;

  const HomeScreen({
    super.key,
    required this.recipes,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Book'),
        actions: [
          IconButton(
            tooltip: 'View Favorites',
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.pushNamed(context, FavoritesScreen.routeName);
            },
          ),
        ],
      ),
      body: ListView.separated(
        itemCount: recipes.length,
        separatorBuilder: (_, __) => const Divider(height: 0),
        itemBuilder: (context, index) {
          final recipe = recipes[index];
          return ListTile(
            title: Text(recipe.name),
            leading: CircleAvatar(
              child: Text(recipe.name.substring(0, 1)),
            ),
            trailing: IconButton(
              icon: Icon(
                recipe.isFavorite ? Icons.favorite : Icons.favorite_border,
              ),
              onPressed: () => onToggleFavorite(recipe),
            ),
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.pushNamed(context, FavoritesScreen.routeName);
        },
        icon: const Icon(Icons.star),
        label: const Text('View Favorites'),
      ),
    );
  }
}
