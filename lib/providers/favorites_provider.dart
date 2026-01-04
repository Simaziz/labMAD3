import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final favoritesProvider = StateNotifierProvider<FavoritesNotifier, List<String>>((ref) {
  return FavoritesNotifier();
});

class FavoritesNotifier extends StateNotifier<List<String>> {
  FavoritesNotifier() : super([]) {
    _loadFavorites();
  }

  // Load saved IDs from local storage [cite: 40]
  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getStringList('favorite_ids') ?? [];
  }

  // Toggle favorite status [cite: 38]
  Future<void> toggleFavorite(String mealId) async {
    final prefs = await SharedPreferences.getInstance();
    if (state.contains(mealId)) {
      state = state.where((id) => id != mealId).toList();
    } else {
      state = [...state, mealId];
    }
    await prefs.setStringList('favorite_ids', state);
  }
}