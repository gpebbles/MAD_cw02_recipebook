import 'package:flutter/material.dart';
import 'models/recipe.dart';
import 'screens/home_screen.dart';
import 'screens/details_screen.dart';
import 'screens/favorites_screen.dart';

void main() {
  runApp(const RecipeBookApp());
}

class RecipeBookApp extends StatefulWidget {
  const RecipeBookApp({super.key});

  @override
  State<RecipeBookApp> createState() => _RecipeBookAppState();
}

class _RecipeBookAppState extends State<RecipeBookApp> {
  // App-level state: one source of truth for recipes & favorites
  final List<Recipe> _recipes = [
    Recipe(
      id: 'r1',
      name: 'Spicy Ramen',
      ingredients: ['Noodles', 'Broth', 'Chili Oil', 'Egg', 'Green Onions'],
      instructions: [
        'Boil noodles 3–4 min.',
        'Warm broth; add chili oil.',
        'Combine noodles + broth.',
        'Top with egg & green onions.'
      ],
    ),
    Recipe(
      id: 'r2',
      name: 'Avocado Toast',
      ingredients: ['Bread', 'Avocado', 'Lemon', 'Salt', 'Pepper', 'Chili Flakes'],
      instructions: [
        'Toast bread.',
        'Mash avocado with lemon, salt, pepper.',
        'Spread and top with chili flakes.'
      ],
    ),
    Recipe(
      id: 'r3',
      name: 'Chicken Alfredo',
      ingredients: ['Pasta', 'Chicken', 'Cream', 'Parmesan', 'Garlic', 'Butter'],
      instructions: [
        'Cook pasta al dente.',
        'Sauté chicken; set aside.',
        'Make sauce with butter, garlic, cream, parmesan.',
        'Combine pasta + chicken + sauce.'
      ],
    ),
  ];

  void _toggleFavorite(Recipe recipe) {
    setState(() {
      recipe.isFavorite = !recipe.isFavorite;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe Book',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      // Using named routes for clarity; pass data with arguments or via constructors.
      routes: {
        '/': (ctx) => HomeScreen(
              recipes: _recipes,
              onToggleFavorite: _toggleFavorite,
            ),
        FavoritesScreen.routeName: (ctx) => FavoritesScreen(
              recipes: _recipes.where((r) => r.isFavorite).toList(),
            ),
      },
      // DetailsScreen needs arguments: pass via onGenerateRoute.
      onGenerateRoute: (settings) {
        if (settings.name == DetailsScreen.routeName) {
          final args = settings.arguments as DetailsArgs;
          return MaterialPageRoute(
            builder: (_) => DetailsScreen(
              recipe: args.recipe,
              onToggleFavorite: _toggleFavorite,
            ),
          );
        }
        return null;
      },
    );
  }
}
