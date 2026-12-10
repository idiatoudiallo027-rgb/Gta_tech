import 'package:flutter/material.dart';

import '../data/tech_data_store.dart';
import 'diagnostic_screen.dart';
import 'faire_demande_screen.dart';
import 'service_detail_screen.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final services = TechDataStore.services;

    return Scaffold(
      appBar: AppBar(title: const Text('GTA TECH — Nos Services')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: services.length,
                itemBuilder: (context, index) {
                  final service = services[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: const Icon(
                        Icons.build_circle,
                        color: Colors.indigo,
                      ),
                      title: Text(
                        service.nom,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(service.descriptionCourte),
                      trailing: Text(
                        '${service.prix.toStringAsFixed(0)} \$',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange,
                        ),
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ServiceDetailScreen(service: service),
                          ),
                        );
                      },
                    ),
                  );
                },
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const DiagnosticScreen(),
                        ),
                      );
                    },
                    child: const Text('Diagnostic'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const FaireDemandeScreen(),
                        ),
                      );
                    },
                    child: const Text('Faire demande'),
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
