// lib/sections/projects_section.dart
import 'package:flutter/material.dart';

import '../utils/hover_scale.dart';
import '../utils/launch_helper.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  final List<Map<String, String>> projects = const [
    {
      'name': 'Portfolio Website',
      'description': 'A Flutter web portfolio showcasing my projects.',
      'url': 'https://github.com/noor-alom/portfolio',
    },
    {
      'name': 'E-commerce App',
      'description': 'A cross-platform shopping app using Flutter & Firebase.',
      'url': 'https://github.com/noor-alom/ecommerce',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Projects',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 16),
          Column(
            children: projects.map((project) {
              return HoverScale(
                child: Card(
                  color: Colors.white12,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    title: Text(
                      project['name']!,
                      style: const TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      project['description']!,
                      style: const TextStyle(color: Colors.white70),
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.open_in_new, color: Colors.white),
                      onPressed: () => launchUrl(project['url']!),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
