// lib/sections/footer_section.dart
import 'package:flutter/material.dart';

class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.white12,
      padding: const EdgeInsets.all(24),
      alignment: Alignment.center,
      child: const Text(
        '© 2025 Md Noor-Alom Siddik. All rights reserved.',
        style: TextStyle(color: Colors.white70),
      ),
    );
  }
}
