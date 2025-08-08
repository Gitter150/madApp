import 'package:flutter/material.dart';


class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

 @override
 Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(title: Text('📞 Contact Me')),
     body: Padding(
       padding: const EdgeInsets.all(16.0),
       child: Column(
         children: [
           Text(
             "Get in Touch",
             style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
           ),
           Divider(),
           SizedBox(height: 10),
           ListTile(
             leading: Icon(Icons.email, color: Colors.teal),
             title: Text("brunda@example.com"),
           ),
           ListTile(
             leading: Icon(Icons.phone, color: Colors.teal),
             title: Text("+91 9876543210"),
           ),
           ListTile(
             leading: Icon(Icons.location_on, color: Colors.teal),
             title: Text("Bengaluru, India"),
           ),
           Spacer(),
           ElevatedButton.icon(
             onPressed: () => Navigator.pop(context),
             icon: Icon(Icons.home),
             label: Text("Back to Home"),
           ),
         ],
       ),
     ),
   );
 }
}
