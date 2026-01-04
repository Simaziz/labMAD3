import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/api_provider.dart';
import '../providers/favorites_provider.dart';
import 'meal_detail_screen.dart';

class FavouriteScreen extends ConsumerWidget {
  const FavouriteScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the list of favorite IDs from local storage
    final favoriteIds = ref.watch(favoritesProvider);
    // Watch the main meals list from the API
    final mealsAsync = ref.watch(mealsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text("My Favorites")),
      body: mealsAsync.when(
        data: (meals) {
          // Filter the API list to only show meals whose ID is in our favorites list
          final favoriteMeals = meals.where((m) => favoriteIds.contains(m.id)).toList();

          if (favoriteMeals.isEmpty) {
            return const Center(child: Text("No favorites saved yet!"));
          }

          return ListView.builder(
            itemCount: favoriteMeals.length,
            itemBuilder: (context, index) {
              final meal = favoriteMeals[index];
              return ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(meal.strMealThumb, width: 50, height: 50, fit: BoxFit.cover),
                ),
                title: Text(meal.strMeal),
                subtitle: Text(meal.strCategory),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => MealDetailScreen(meal: meal))
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text("Error loading favorites: $err")),
      ),
    );
  }
}