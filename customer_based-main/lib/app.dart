import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'constants/themes.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';

class GreenServeApp extends StatelessWidget {
  const GreenServeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GaragXpert',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: StreamBuilder<User?>(
        stream: FirebaseAuth.instance.authStateChanges(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasData) {
            return const HomeScreen();
          }
          return const LoginScreen();
        },
      ),
      debugShowCheckedModeBanner: false,
    );
  }
}
