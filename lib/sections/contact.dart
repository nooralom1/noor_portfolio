import 'package:flutter/material.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue.shade50,
      padding: const EdgeInsets.symmetric(vertical: 50, horizontal: 20),
      child: Column(
        children: [
          const Text(
            "Contact Me",
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          const Text(
            "Let’s connect! Reach out to me anytime.",
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 20,
            alignment: WrapAlignment.center,
            children: const [
              ContactCard(icon: Icons.email, text: "nooralomsiddik@gmail.com"),
              ContactCard(icon: Icons.phone, text: "+8801707418534"),
              ContactCard(icon: Icons.link, text: "github.com/nooralom"),
              ContactCard(icon: Icons.link, text: "linkedin.com/in/nooralom"),
            ],
          ),
        ],
      ),
    );
  }
}

class ContactCard extends StatelessWidget {
  final IconData icon;
  final String text;
  const ContactCard({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, color: Colors.blue),
      label: Text(text),
      backgroundColor: Colors.white,
      elevation: 2,
      shadowColor: Colors.black45,
      padding: const EdgeInsets.all(8),
    );
  }
}
