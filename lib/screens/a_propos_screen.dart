import 'package:flutter/material.dart';

import 'assistance_screen.dart';

class AProposScreen extends StatelessWidget {
  final VoidCallback? onRetourAccueil;

  const AProposScreen({super.key, this.onRetourAccueil});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GTA TECH — À propos')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              'A propos de nous',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.lightBlue,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Column(
                children: [
                  Icon(Icons.groups, size: 64, color: Colors.indigo),
                  SizedBox(height: 10),
                  Text(
                    'Mission',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 4),
                  Text('GTA TECH experts depuis 2020'),
                  Text('• Réparation rapide'),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Contact',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.indigo,
                ),
              ),
            ),
            const SizedBox(height: 10),
            const Card(
              child: ListTile(
                leading: Icon(Icons.phone, color: Colors.indigo),
                title: Text('Tél : 514-555-0123'),
              ),
            ),
            const Card(
              child: ListTile(
                leading: Icon(Icons.email, color: Colors.indigo),
                title: Text('Email : contact@gtatech.ca'),
              ),
            ),
            const Card(
              child: ListTile(
                leading: Icon(Icons.location_on, color: Colors.indigo),
                title: Text('Adresse : Toronto'),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      if (onRetourAccueil != null) {
                        onRetourAccueil!();
                      } else {
                        Navigator.pop(context);
                      }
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
                    icon: const Icon(Icons.chat),
                    label: const Text('Nous Contacter'),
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
