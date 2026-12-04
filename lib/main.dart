import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/main_layout.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // google-services.json / firebase_options.dart அமைத்த பிறகு கீழே உள்ள வரியை uncomment செய்யவும்:
  // await Firebase.initializeApp();
  runApp(const MyInstagramApp());
}

class MyInstagramApp extends StatelessWidget {
  const MyInstagramApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Instagram Clone',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: Colors.black,
        appBarTheme: const AppBarTheme(backgroundColor: Colors.black),
      ),
      home: const MainLayout(),
    );
  }
}
