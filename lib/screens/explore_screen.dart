import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/api_provider.dart';

class ExploreScreen extends ConsumerStatefulWidget {
  @override
  _ExploreScreenState createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  String selectedCategory = "All";

  @override
  Widget build(BuildContext context) {
    final mealsAsync = ref.watch(mealsProvider);
    final categories = ["All", "Beef", "Chicken", "Dessert", "Vegetarian"]; // Example list

    return Scaffold(
      appBar: AppBar(title: const Text("Explore Recipes")),
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: categories.map((cat) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4.0),
                child: FilterChip(
                  label: Text(cat),
                  selected: selectedCategory == cat,
                  onSelected: (selected) => setState(() => selectedCategory = cat),
                ),
              )).toList(),
            ),
          ),
          Expanded(
            child: mealsAsync.when(
              data: (meals) {
                final filtered = selectedCategory == "All"
                    ? meals
                    : meals.where((m) => m.strCategory == selectedCategory).toList();
                return ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (context, index) => ListTile(
                    title: Text(filtered[index].strMeal),
                    leading: Image.network(filtered[index].strMealThumb, width: 50),
                  ),
                );
              },
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, stack) => Text('Error: $err'),
            ),
          ),
        ],
      ),
    );
  }
}