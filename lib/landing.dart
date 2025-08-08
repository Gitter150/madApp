import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'about_screen.dart';
import 'contact_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // Initially set to light mode
  bool _isDarkMode = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Brunda - Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        primarySwatch: Colors.teal,
        brightness: Brightness.dark,
      ),
      themeMode: _isDarkMode ? ThemeMode.dark : ThemeMode.light, // Toggle the theme based on _isDarkMode

      // Step 1: Set initial route
      initialRoute: '/',

      // Step 2: Define all named routes
      routes: {
        '/': (context) => HomeScreen(
          toggleTheme: () {
            setState(() {
              _isDarkMode = !_isDarkMode;  // Toggle the theme
            });
          },
        ),
        '/about': (context) => AboutScreen(),
        '/contact': (context) => ContactScreen(),
      },
    );
  }
}
