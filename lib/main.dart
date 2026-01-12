import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:school_app/demo/models/database_provider.dart';
import 'package:school_app/demo/screens/auth/login_screen.dart';
import 'package:school_app/demo/screens/auth/signup_screen.dart';
import 'package:school_app/demo/screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => DatabaseProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: LoginScreen.routeName, // Chuyển đến màn hình đăng nhập đầu tiên
      routes: {
        LoginScreen.routeName: (_) => const LoginScreen(),
        SignupScreen.routeName: (_) => SignupScreen(),
        HomeScreen.name: (_) => const HomeScreen(),
      },
    );PS C:\Users\huynh\OneDrive\Desktop\SchoolApp>    flutter run
    Connected devices:
    Windows (desktop) • windows • windows-x64    • Microsoft Windows [Version 10.0.26200.7462]
    Edge (web)        • edge    • web-javascript • Microsoft Edge 143.0.3650.139
    [1]: Windows (windows)
    [2]: Edge (edge)
    Please choose one (or "q" to quit): 1
    Launching lib\main.dart on Windows in debug mode...
    Error: Unable to find suitable Visual Studio toolchain. Please run `flutter doctor` for more details.
  }
}