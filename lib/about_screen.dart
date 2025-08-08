import 'package:flutter/material.dart';


class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

 @override
 Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(title: Text('📄 My Resume')),
     body: Padding(
       padding: const EdgeInsets.all(16.0),
       child: SingleChildScrollView(
         child: Column(
           crossAxisAlignment: CrossAxisAlignment.start,
           children: [
             Text("Brunda G", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
             Text("Assistant Professor | Technology Mentor", style: TextStyle(fontSize: 18)),
             SizedBox(height: 20),


             Text("📌 Professional Summary", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
             Text(
               "I am an enthusiastic and innovative technology professional with expertise in empowering students and teams "
               "through hands-on learning and practical projects. My work spans across mobile app development, cloud technologies, "
               "DevOps automation, and AI-driven workflows. I believe in bridging the gap between academia and industry by "
               "building real-world skills in learners.",
               style: TextStyle(fontSize: 16),
             ),
             SizedBox(height: 20),


             Text("💼 Skills & Expertise", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
             Text(
               "• Flutter & Mobile App Development\n"
               "• DevOps, CI/CD & Cloud Deployment\n"
               "• AI & Agentic Workflows\n"
               "• Data Visualization (Python, Power BI, Tableau)\n"
               "• Git, GitHub, and Agile Project Management\n"
               "• Mentoring and guiding student projects to success",
               style: TextStyle(fontSize: 16),
             ),
             SizedBox(height: 20),


             Text("🏆 Achievements", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
             Text(
               "• Guided numerous student projects leading to internships and job offers.\n"
               "• Conducted Faculty Development Programs on AI, DevOps, and automation tools.\n"
               "• Developed academic tools integrating Agile and automation principles.\n"
               "• Successfully implemented cloud-based and on-premise DevOps pipelines.",
               style: TextStyle(fontSize: 16),
             ),
             SizedBox(height: 30),


             Center(
               child: ElevatedButton.icon(
                 onPressed: () => Navigator.pop(context),
                 icon: Icon(Icons.home),
                 label: Text("Back to Home"),
               ),
             ),
           ],
         ),
       ),
     ),
   );
 }
}
