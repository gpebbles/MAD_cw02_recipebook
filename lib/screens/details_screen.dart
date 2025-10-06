import 'package:flutter/material.dart';
import '../models/recipe.dart';

class DetailsArgs {
  final Recipe recipe;
  DetailsArgs({required this.recipe});
}

class DetailsScreen extends StatelessWidget {
  static const routeName = '/details';

  final Recipe recipe;
  final void Function(Recipe) onToggleFavorite;

  const DetailsScreen({
    super.key,
    required this.recipe,
    required this.onToggleFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.name),
        actions: [
          IconButton(
            tooltip: recipe.isFavorite ? 'Unfavorite' : 'Favorite',
            icon: Icon(recipe.isFavorite ? Icons.favorite : Icons.favorite_border),
            onPressed: () => onToggleFavorite(recipe),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Row(
              children: [
                Icon(
                  recipe.isFavorite ? Icons.star : Icons.star_border,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Text(
                  recipe.isFavorite ? 'Favorite' : 'Not Favorite',
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text('Ingredients', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            ...recipe.ingredients.map(
              (ing) => ListTile(
                dense: true,
                leading: const Icon(Icons.check),
                title: Text(ing),
                contentPadding: EdgeInsets.zero,
              ),
            ),
            const SizedBox(height: 16),
            Text('Instructions', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 8),
            ...recipe.instructions.asMap().entries.map(
              (e) => ListTile(
                dense: true,
                leading: CircleAvatar(
                  radius: 12,
                  child: Text('${e.key + 1}'),
                ),
                title: Text(e.value),
                contentPadding: EdgeInsets.zero,
              ),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              icon: Icon(recipe.isFavorite ? Icons.favorite : Icons.favorite_border),
              label: Text(recipe.isFavorite ? 'Unfavorite' : 'Mark as Favorite'),
              onPressed: () => onToggleFavorite(recipe),
            ),
          ],
        ),
      ),
    );
  }
}
