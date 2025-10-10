// lib/sections/skills_section.dart
import 'package:flutter/material.dart';

import '../utils/hover_scale.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  final List<String> skills = const [
    'Flutter',
    'Dart',
    'Firebase',
    'SQLite',
    'GetX',
    'REST APIs',
    'UI/UX Design',
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Skills',
            style: Theme.of(
              context,
            ).textTheme.headlineMedium?.copyWith(color: Colors.white),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 16,
            runSpacing: 12,
            children: skills.map((skill) {
              return HoverScale(
                child: Chip(
                  label: Text(
                    skill,
                    style: const TextStyle(color: Colors.white),
                  ),
                  backgroundColor: Colors.blueGrey.withOpacity(0.6),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
