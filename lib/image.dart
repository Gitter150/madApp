import 'package:flutter/material.dart';

void main() {
   runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Column Example',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Linus Torvalds\' Profile'),
        ),
        body: const Center(
          child: UserProfile(),
        ),
      ),
    );
  }
}

class UserProfile extends StatelessWidget {
  const UserProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        CircleAvatar(
          radius: 100,
          backgroundImage: NetworkImage(
              'data:image/webp;base64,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'), // Replace with your image URL
        ),
        SizedBox(height: 20),
        Text(
          'Linus Torvalds',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 10),
        Text(
          'Finnish Software Engineer',
          style: TextStyle(
            fontSize: 18,
            color: Colors.grey,
          ),
        ),
        SizedBox(height: 20),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Linus Torvalds developed the linux kernel and git version control tool.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16),
          ),
        ),
      ],
    );
  }
}