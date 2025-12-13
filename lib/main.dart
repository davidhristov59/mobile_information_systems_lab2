import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:mobile_information_systems_lab2/screens/favourites_screen.dart';
import 'package:mobile_information_systems_lab2/screens/meal_detail_screen.dart';
import 'package:mobile_information_systems_lab2/services/favourites_service.dart';
import 'package:mobile_information_systems_lab2/services/notifications_service.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'screens/categories_screen.dart';

Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("Background message: ${message.messageId}");
}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

  await NotificationService.initialize();

  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    print('Foreground message: ${message.notification?.title}');

    if (message.notification != null) {
      NotificationService.showNotification(
        id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title: message.notification!.title ?? 'New Message',
        body: message.notification!.body ?? '',
      );
    }
  });

  NotificationService.scheduleDailyRecipeNotification(hour: 10, minutes: 0);

  try {
    String? token = await FirebaseMessaging.instance.getToken();
    print("FCM Token: $token");
  } catch (e) {
    print("Could not get FCM token: $e");
  }

  FirebaseMessaging.instance.onTokenRefresh.listen((token) {
    print("New FCM Token: $token");
  });

  runApp(
    ChangeNotifierProvider(create: (_) => FavouriteService(), child: MealApp()),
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