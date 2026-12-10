import 'package:flutter/material.dart';

import 'faire_demande_screen.dart';

class AssistanceScreen extends StatelessWidget {
  const AssistanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GTA TECH — Assistance')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Assistance',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 12),
            const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.circle, size: 12, color: Colors.lightGreen),
                SizedBox(width: 8),
                Text('Statut : En ligne', style: TextStyle(fontSize: 16)),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.headset_mic,
                size: 88,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FaireDemandeScreen(
                        problemeInitial: 'Assistance en direct',
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.support),
                label: const Text('Démarrer Session'),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Ligne technique GTA TECH : 514-555-0123'),
                    ),
                  );
                },
                icon: const Icon(Icons.phone),
                label: const Text('Appeler Technicien'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
