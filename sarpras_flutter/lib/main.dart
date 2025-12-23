import 'package:flutter/material.dart';
import 'package:sarpras_flutter/screens/main_layout.dart';
import 'package:sarpras_flutter/screens/login_screen.dart';
import 'package:sarpras_flutter/services/auth_service.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SARPRAS App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF03A6A1)),
        useMaterial3: true,
      ),
      home: FutureBuilder(
        future: AuthService.loadSavedData(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          return FutureBuilder(
            future: AuthService.isLoggedIn(),
            builder: (context, loginSnapshot) {
              if (loginSnapshot.connectionState == ConnectionState.waiting) {
                return Scaffold(
                  body: Center(child: CircularProgressIndicator()),
                );
              }

              final isLoggedIn = loginSnapshot.data ?? false;
              print('🚀 App started - Logged in: $isLoggedIn');

              return isLoggedIn ? MainLayout() : LoginScreen();
            },
          );
        },
      ),
    );
  }
}