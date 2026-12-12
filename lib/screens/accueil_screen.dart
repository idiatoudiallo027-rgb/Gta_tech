import 'package:flutter/material.dart';

import 'faire_demande_screen.dart';

class AccueilScreen extends StatelessWidget {
  final VoidCallback onVoirServices;

  const AccueilScreen({super.key, required this.onVoirServices});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'GTA TECH',
                style: TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 25, 43, 142),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Bienvenue chez GTA TECH',
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.w600),
              ),
              const Text(
                'Support informatique rapide et fiable',
                style: TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 245, 235, 238),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.laptop_mac,
                  size: 90,
                  color: Colors.indigo,
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const FaireDemandeScreen(
                          problemeInitial: 'Dépannage Urgent',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.support_agent),
                  label: const Text('Dépannage Urgent'),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: onVoirServices,
                  icon: const Icon(Icons.list_alt),
                  label: const Text('Voir nos Services'),
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade400),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.schedule, size: 18),
                    SizedBox(width: 8),
                    Text('Horaires: 9h–18h • Lundi–Samedi'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
