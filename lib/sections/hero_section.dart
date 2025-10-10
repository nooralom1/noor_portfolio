import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:flutter/material.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).textTheme;

    return Container(
      margin: const EdgeInsets.only(top: 40),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.06),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
        boxShadow: [
          BoxShadow(
            offset: const Offset(0, 10),
            blurRadius: 30,
            color: Colors.black.withOpacity(0.25),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Flutter • Mobile • Web',
                  style: TextStyle(color: Colors.white),
                ),
                const SizedBox(height: 16),
                Text(
                  'Md Noor-Alom Siddik',
                  style: theme.headlineLarge?.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 8),
                DefaultTextStyle(
                  style: const TextStyle(fontSize: 18.0, color: Colors.white70),
                  child: AnimatedTextKit(
                    repeatForever: true,
                    animatedTexts: [
                      TypewriterAnimatedText(
                        'Flutter Developer | Cross-platform Apps',
                        speed: Duration(milliseconds: 50),
                      ),
                      TypewriterAnimatedText(
                        'Clean Architecture • Performance • UX',
                        speed: Duration(milliseconds: 50),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'I build responsive Flutter apps for Android, iOS, and Web using Firebase, SQLite, and GetX.',
                  style: theme.bodyLarge?.copyWith(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(width: 24),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.network(
              'https://lh3.googleusercontent.com/a/ACg8ocJ9044cDTIdpJn9ElpdYPeE_PeD7sDjC1WPvp77cGJmTzZXm0a6=s288-c-no',
              width: 200,
              height: 220,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}
