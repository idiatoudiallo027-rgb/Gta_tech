import 'package:flutter/material.dart';

import 'faire_demande_screen.dart';

class DiagnosticScreen extends StatefulWidget {
  const DiagnosticScreen({super.key});

  @override
  State<DiagnosticScreen> createState() => _DiagnosticScreenState();
}

class _DiagnosticScreenState extends State<DiagnosticScreen> {
  int _etapeActuelle = 1;
  String? _problemeSelectionne;
  String _frequence = 'Depuis quelques jours';

  final List<Map<String, dynamic>> _problemes = [
    {'label': 'Windows', 'icon': Icons.window},
    {'label': 'Virus', 'icon': Icons.security},
    {'label': 'Lent', 'icon': Icons.speed},
    {'label': 'Écran Blue', 'icon': Icons.monitor},
  ];

  final List<String> _frequences = [
    "Aujourd'hui",
    'Depuis quelques jours',
    "Depuis plus d'une semaine",
    'Occasionnel',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GTA TECH — Diagnostic rapide')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Diagnostic rapide',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.deepOrange,
              ),
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: _etapeActuelle / 2),
            const SizedBox(height: 6),
            Text('Étape $_etapeActuelle sur 2'),
            const SizedBox(height: 20),
            if (_etapeActuelle == 1) ...[
              const Text(
                'Quel est le problème ?',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: GridView.builder(
                  itemCount: _problemes.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.25,
                  ),
                  itemBuilder: (context, index) {
                    final item = _problemes[index];
                    final label = item['label'] as String;
                    final icon = item['icon'] as IconData;
                    final estChoisi = _problemeSelectionne == label;

                    return InkWell(
                      onTap: () {
                        setState(() {
                          _problemeSelectionne = label;
                        });
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        decoration: BoxDecoration(
                          color: estChoisi ? Colors.blue.shade50 : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: estChoisi
                                ? Colors.indigo
                                : Colors.grey.shade300,
                            width: estChoisi ? 2 : 1,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(icon, size: 34, color: Colors.indigo),
                            const SizedBox(height: 8),
                            Text(
                              label,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ] else ...[
              Text(
                'Problème sélectionné : ${_problemeSelectionne ?? "Non précisé"}',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Depuis quand le problème apparaît-il ?',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 10),
              ..._frequences.map(
                (freq) => RadioListTile<String>(
                  title: Text(freq),
                  value: freq,
                  groupValue: _frequence,
                  onChanged: (value) {
                    if (value != null) {
                      setState(() {
                        _frequence = value;
                      });
                    }
                  },
                ),
              ),
              const Spacer(),
            ],
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      if (_etapeActuelle == 2) {
                        setState(() => _etapeActuelle = 1);
                      } else {
                        Navigator.pop(context);
                      }
                    },
                    child: const Text('Retour'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (_etapeActuelle == 1) {
                        if (_problemeSelectionne == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Choisis d\'abord un problème.'),
                            ),
                          );
                          return;
                        }
                        setState(() => _etapeActuelle = 2);
                      } else {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FaireDemandeScreen(
                              problemeInitial: _problemeSelectionne,
                              descriptionInitiale: 'Fréquence : $_frequence',
                            ),
                          ),
                        );
                      }
                    },
                    child: Text(_etapeActuelle == 1 ? 'Suivant' : 'Continuer'),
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
