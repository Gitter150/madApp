import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ScaleAnimationExample(),
    );
  }
}

class ScaleAnimationExample extends StatefulWidget {
  const ScaleAnimationExample({super.key});

  @override
  _ScaleAnimationExampleState createState() => _ScaleAnimationExampleState();
}

class _ScaleAnimationExampleState extends State<ScaleAnimationExample> {
  double _scale = 1.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Scale Animation')),
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              _scale = _scale == 1.0 ? 2.0 : 1.0;
            });
          },
          child: AnimatedContainer(
            duration: Duration(seconds: 2),
            width: 100 * _scale,
            height: 100 * _scale,
            color: const Color.fromARGB(255, 204, 45, 151),
            child: Center(
              child: Text(
                'Tap Me!',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
