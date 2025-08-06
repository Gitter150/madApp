import 'package:flutter/material.dart';

void main() {
    runApp(MyApp());
}

class MyApp extends StatelessWidget {
    @override
    Widget build(BuildContext context) {
        return MaterialApp(
            home: Scaffold(
                appBar: AppBar(
                    title: const Text('Flutter Class'),
                    backgroundColor: Color.fromARGB(192, 204, 16, 148),
                ),
                body: const Center(
                    child: Text(
                        "Hello, World",
                        style: TextStyle(
                            fontStyle: FontStyle.italic,
                            fontSize: 40.0,
                            fontWeight: FontWeight.bold,
                            color: Color.fromARGB(0, 175, 19, 19),
                        ),
                    ),
                ),
            )
        ); 
    }
}