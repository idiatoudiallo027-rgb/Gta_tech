import 'package:flutter/material.dart';

import '../models/demande_support.dart';
import 'assistance_screen.dart';

class DemandeEnvoyeeScreen extends StatelessWidget {
  final DemandeSupport demande;
  final VoidCallback onRetourAccueil;

  const DemandeEnvoyeeScreen({
    super.key,
    required this.demande,
    required this.onRetourAccueil,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GTA TECH — Confirmation')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, size: 80, color: Colors.green),
            const SizedBox(height: 12),
            const Text(
              'Demande Envoyée',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Merci, le technicien vous contactera bientôt !',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Récapitulatif',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text('Nom : ${demande.nomComplet}'),
                  Text('Problème : ${demande.typeProbleme}'),
                  if (demande.description.isNotEmpty)
                    Text('Description : ${demande.description}'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      onRetourAccueil();
                    },
                    icon: const Icon(Icons.home),
                    label: const Text('Retour Accueil'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const AssistanceScreen(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.headset_mic),
                    label: const Text('Contacter Support'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
