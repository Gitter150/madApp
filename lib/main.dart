import 'package:flutter/material.dart';

void main() {
  runApp( MyApp() );
}

class MyApp extends StatelessWidget {
    const MyApp({super.key});
    @override
    Widget build(BuildContext context) {
      return MaterialApp(
        theme: ThemeData.dark(),
        home: Scaffold(
          appBar: AppBar(title: Text("Flutter App Homescreen")),
          body: Center(child: Text("Hello World")),
          floatingActionButton: FloatingActionButton( 
            onPressed: () {
              print("How to make this function change the theme of this homepage??");
            },
            backgroundColor: const Color.fromARGB(255, 56, 55, 55),
            child: Icon(Icons.dark_mode),
          )
        ),
      );
    }
}