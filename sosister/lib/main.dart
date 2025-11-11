import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/story_sharing_screen.dart';
import 'screens/safe_spaces_screen.dart';
import 'screens/emergency_screen.dart';
import 'screens/quiz_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/resources_screen.dart';

void main() {
  runApp(SosisterApp());
}

class SosisterApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sosister - Gender Equality Platform',
      theme: ThemeData(
        primarySwatch: Colors.purple,
        colorScheme: ColorScheme.fromSwatch(
          primarySwatch: Colors.purple,
        ).copyWith(secondary: Colors.pink),
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: Colors.grey[50],
        useMaterial3: true,
      ),
      home: HomeScreen(),
      debugShowCheckedModeBanner: false,
      routes: {
        '/home': (context) => HomeScreen(),
        '/stories': (context) => StorySharingScreen(),
        '/safe-spaces': (context) => SafeSpacesScreen(),
        '/emergency': (context) => EmergencyScreen(),
        '/quiz': (context) => QuizScreen(),
        '/profile': (context) => ProfileScreen(),
        '/resources': (context) => ResourcesScreen(),
      },
    );
  }
}