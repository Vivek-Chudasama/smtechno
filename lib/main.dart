import 'package:flutter/material.dart';

import 'register_page.dart';
import 'view_users_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SQLite Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),

      // 🔹 Start app from Registration Page
      home: const RegisterPage(),

      // 🔹 Optional named routes
      routes: {
        '/register': (_) => const RegisterPage(),
        '/view': (_) => const ViewUsersPage(),
      },
    );
  }
}