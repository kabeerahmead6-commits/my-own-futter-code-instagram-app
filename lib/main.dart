import 'package:flutter/material.dart';
import 'screens/main_layout.dart';

void main() {
  // Firebase இணைக்கும்போது:
  // WidgetsFlutterBinding.ensureInitialized();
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
      home: const MainLayout(), // Login முடிந்ததும் இங்கு வரும்
    );
  }
}
