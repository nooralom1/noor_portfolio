import 'package:flutter/material.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      {
        "title": "E-commerce App",
        "desc": "A shopping app with cart, checkout, and SQLite database.",
      },
      {
        "title": "Travel App",
        "desc": "Plan trips, chat, and explore destinations.",
      },
      {
        "title": "Intermittent Fasting Timer",
        "desc": "Track fasting with countdown timers and history.",
      },
      {
        "title": "Portfolio Website",
        "desc": "Responsive Flutter web portfolio hosted on Netlify.",
      },
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 20),
      child: Column(
        children: [
          const Text(
            "Projects",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          Column(
            children: projects
                .map(
                  (p) => Card(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    elevation: 3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ListTile(
                      leading: const Icon(Icons.apps, color: Colors.blue),
                      title: Text(p["title"]!),
                      subtitle: Text(p["desc"]!),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
