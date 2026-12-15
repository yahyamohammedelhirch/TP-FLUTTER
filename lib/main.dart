import 'package:flutter/material.dart';
import 'views/homa_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '212 MARLIX',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: const Color(0xFF490D20),
        scaffoldBackgroundColor: const Color(0xFF490D20),
      ),
      home: const HomePage(),
    );
  }
}