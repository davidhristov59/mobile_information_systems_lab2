import 'package:flutter/material.dart';
import 'package:mobile_information_systems_lab2/screens/favourites_screen.dart';
import 'package:mobile_information_systems_lab2/screens/meal_detail_screen.dart';
import 'package:mobile_information_systems_lab2/services/favourites_service.dart';
import 'package:provider/provider.dart';
import 'screens/categories_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => FavouriteService(),
      child: MealApp(),
    ),
  );
}

class MealApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meal Recipes',
      theme: ThemeData(primarySwatch: Colors.orange),
        initialRoute: '/',
        routes: {
          '/': (context) => CategoriesScreen(),
          '/favorites': (context) => FavouritesScreen(),
          '/meal-details': (context) {
            final mealId = ModalRoute
                .of(context)!
                .settings
                .arguments as String;
            return MealDetailScreen(mealId: mealId);
          },
        }
    );
  }
}