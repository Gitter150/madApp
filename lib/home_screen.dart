import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  // Function to toggle the theme, passed from MyApp
  final VoidCallback toggleTheme;

  // Constructor to accept the toggleTheme function
  const HomeScreen({super.key, required this.toggleTheme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('🏠 Home')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/profile.jpg'),
            ),
            SizedBox(height: 20),
            Text(
              "Hi, I am Intellecat 👋",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              "An aspiring software engineer, passionate about mathematics and CS",
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 40),
            ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/about'),
              icon: Icon(Icons.person),
              label: Text("View My Resume"),
            ),
            SizedBox(height: 10),
            ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, '/contact'),
              icon: Icon(Icons.contact_mail),
              label: Text("Contact Me"),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: toggleTheme, // Call the toggleTheme function passed from MyApp
        child: Icon(Icons.dark_mode),
      ),
    );
  }
}
