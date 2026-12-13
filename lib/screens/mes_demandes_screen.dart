import 'package:flutter/material.dart';

import '../models/demande_support.dart';
import 'faire_demande_screen.dart';

class MesDemandesScreen extends StatelessWidget {
  const MesDemandesScreen({super.key});

  void _ouvrirModification(
    BuildContext context,
    int index,
    DemandeSupport actuelle,
  ) {
    final nomCtrl = TextEditingController(text: actuelle.nomComplet);
    final descCtrl = TextEditingController(text: actuelle.description);
    String problemeSelectionne = actuelle.typeProbleme;

    final typesProblemes = <String>{
      actuelle.typeProbleme,
      'Réparation Windows',
      'Problème Wi-Fi / Réseau',
      'Suppression de virus',
      'Maintenance matérielle',
      'Installation imprimante',
    }.toList();

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('Modifier la demande'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nomCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Nom complet',
                      ),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: problemeSelectionne,
                      decoration: const InputDecoration(
                        labelText: 'Type de problème',
                      ),
                      items: typesProblemes
                          .map(
                            (p) => DropdownMenuItem(value: p, child: Text(p)),
                          )
                          .toList(),
                      onChanged: (val) {
                        if (val != null) {
                          setDialogState(() => problemeSelectionne = val);
                        }
                      },
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: descCtrl,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Description',
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Annuler'),
                ),
                ElevatedButton(
                  onPressed: () {
                    final nom = nomCtrl.text.trim();
                    if (nom.isEmpty) return;
                    DemandesStore.instance.modifier(
                      index,
                      actuelle.copyWith(
                        nomComplet: nom,
                        typeProbleme: problemeSelectionne,
                        description: descCtrl.text.trim(),
                      ),
                    );
                    Navigator.pop(ctx);
                  },
                  child: const Text('Enregistrer'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Mes Demandes & Rapport'),
        backgroundColor: const Color(0xFF1E1B8A),
        foregroundColor: Colors.white,
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFFF38B4A),
        foregroundColor: Colors.white,
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FaireDemandeScreen()),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Nouvelle demande'),
      ),
      body: AnimatedBuilder(
        animation: DemandesStore.instance,
        builder: (context, _) {
          final store = DemandesStore.instance;
          final demandes = store.demandes;
          final rapport = store.rapportParProbleme;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Section Rapport / Résumé
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF93C5FD)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Rapport des demandes',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1E1B8A),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Total des demandes enregistrées : ${store.totalDemandes}',
                    ),
                    if (rapport.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      ...rapport.entries.map(
                        (e) => Text('• ${e.key} : ${e.value}'),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Liste des demandes',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1E1B8A),
                ),
              ),
              const SizedBox(height: 10),
              if (demandes.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Text(
                    'Aucune demande enregistrée pour le moment. Clique sur "Nouvelle demande" pour en ajouter une.',
                    textAlign: TextAlign.center,
                  ),
                )
              else
                ...List.generate(demandes.length, (index) {
                  final d = demandes[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(
                        '${d.typeProbleme} — ${d.nomComplet}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        d.description.isEmpty
                            ? 'Aucune description'
                            : d.description,
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            tooltip: 'Modifier',
                            icon: const Icon(
                              Icons.edit,
                              color: Color(0xFF1D4ED8),
                            ),
                            onPressed: () =>
                                _ouvrirModification(context, index, d),
                          ),
                          IconButton(
                            tooltip: 'Supprimer',
                            icon: const Icon(
                              Icons.delete,
                              color: Color(0xFFDC2626),
                            ),
                            onPressed: () => store.supprimer(index),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
            ],
          );
        },
      ),
    );
  }
}
