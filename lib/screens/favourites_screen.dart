import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mobile_information_systems_lab2/services/favourites_service.dart';
import '../widgets/meal_card.dart';

class FavouritesScreen extends StatelessWidget {
  const FavouritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavouriteService>().favourites;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Омилени рецепти"),
        centerTitle: true,
      ),
      body: favorites.isEmpty
          ? const Center(
        child: Text(
          "Немате додадено омилени рецепти",
          style: TextStyle(fontSize: 18, color: Colors.grey),
          textAlign: TextAlign.center,
        ),
      )
          : GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.75,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: favorites.length,
        itemBuilder: (context, index) {
          final meal = favorites[index];
          return MealCard(
            meal: meal,
            onTap: () {
              Navigator.pushNamed(
                context,
                '/meal-details',
                arguments: meal.id,
              );
            },
          );
        },
      ),
    );
  }
}