import 'package:finan/screens/home.dart';
import 'package:flutter/material.dart';
import 'package:finan/screens/login_page.dart';
import 'package:finan/screens/connexion.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const Home(),
    );
  }
}