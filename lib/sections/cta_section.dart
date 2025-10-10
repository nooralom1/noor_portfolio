// lib/sections/cta_section.dart
import 'package:flutter/material.dart';

import '../utils/hover_scale.dart';
import '../utils/launch_helper.dart';

class CTASection extends StatelessWidget {
  const CTASection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: HoverScale(
        child: ElevatedButton(
          onPressed: () => launchUrl('mailto:noor@example.com'),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Text('Hire Me', style: TextStyle(fontSize: 18)),
          ),
        ),
      ),
    );
  }
}
