import 'package:flutter/material.dart';

import '../data/tech_data_store.dart';
import '../models/demande_support.dart';
import 'demande_envoyee_screen.dart';

class FaireDemandeScreen extends StatefulWidget {
  final String? problemeInitial;
  final String? descriptionInitiale;
  final VoidCallback? onRetourAccueil;

  const FaireDemandeScreen({
    super.key,
    this.problemeInitial,
    this.descriptionInitiale,
    this.onRetourAccueil,
  });

  @override
  State<FaireDemandeScreen> createState() => _FaireDemandeScreenState();
}

class _FaireDemandeScreenState extends State<FaireDemandeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _emailController = TextEditingController();
  final _telephoneController = TextEditingController();
  final _descriptionController = TextEditingController();

  final List<String> _typesProbleme = [
    'Suppression Virus',
    'Réparation Windows',
    'Optimisation',
    'Récupération données',
    'Installations',
    'Lent',
    'Écran Blue',
    'Dépannage Urgent',
    'Assistance en direct',
  ];

  late String _typeSelectionne;
  String? _idEnModification;

  @override
  void initState() {
    super.initState();
    if (widget.problemeInitial != null &&
        _typesProbleme.contains(widget.problemeInitial)) {
      _typeSelectionne = widget.problemeInitial!;
    } else {
      _typeSelectionne = _typesProbleme.first;
    }

    if (widget.descriptionInitiale != null) {
      _descriptionController.text = widget.descriptionInitiale!;
    }
  }

  @override
  void dispose() {
    _nomController.dispose();
    _emailController.dispose();
    _telephoneController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _reinitialiserFormulaire() {
    _nomController.clear();
    _emailController.clear();
    _telephoneController.clear();
    _descriptionController.clear();
    setState(() {
      _idEnModification = null;
      _typeSelectionne = _typesProbleme.first;
    });
  }

  void _preparerModification(DemandeSupport demande) {
    setState(() {
      _idEnModification = demande.id;
      _nomController.text = demande.nomComplet;
      _emailController.text = demande.email;
      _telephoneController.text = demande.telephone;
      _descriptionController.text = demande.description;
      if (_typesProbleme.contains(demande.typeProbleme)) {
        _typeSelectionne = demande.typeProbleme;
      }
    });
  }

  void _supprimerDemande(String id) {
    setState(() {
      TechDataStore.supprimerDemande(id);
      if (_idEnModification == id) {
        _idEnModification = null;
      }
    });
    ScaffoldMessenger.of(context)
        .showSnackBar(const SnackBar(content: Text('Demande supprimée.')));
  }

  void _soumettreFormulaire() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final nom = _nomController.text.trim();
    final email = _emailController.text.trim();
    final telephone = _telephoneController.text.trim();
    final description = _descriptionController.text.trim();

    if (_idEnModification != null) {
      final demandeModifiee = DemandeSupport(
        id: _idEnModification!,
        nomComplet: nom,
        email: email,
        telephone: telephone,
        typeProbleme: _typeSelectionne,
        description: description,
        statut: 'Modifiée',
      );
      setState(() {
        TechDataStore.modifierDemande(_idEnModification!, demandeModifiee);
        _idEnModification = null;
      });
      _reinitialiserFormulaire();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Demande mise à jour avec succès.')),
      );
      return;
    }

    final nouvelleDemande = DemandeSupport(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      nomComplet: nom,
      email: email,
      telephone: telephone,
      typeProbleme: _typeSelectionne,
      description: description,
      statut: 'En attente',
    );

    setState(() {
      TechDataStore.ajouterDemande(nouvelleDemande);
    });
    _reinitialiserFormulaire();

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DemandeEnvoyeeScreen(
          demande: nouvelleDemande,
          onRetourAccueil:
              widget.onRetourAccueil ?? () => Navigator.pop(context),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final demandes = TechDataStore.demandes;

    return Scaffold(
      appBar: AppBar(title: const Text('GTA TECH — Faire une demande')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Faire une demande',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.lightBlue,
              ),
            ),
            const SizedBox(height: 12),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nomController,
                    decoration: const InputDecoration(
                      labelText: 'Nom et Prénom',
                      hintText: 'Entrer votre Nom',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Veuillez saisir votre nom et prénom';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email adresse',
                      hintText: 'Entrer email',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || !value.contains('@')) {
                        return 'Veuillez saisir une adresse email valide';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _telephoneController,
                    keyboardType: TextInputType.phone,
                    decoration: const InputDecoration(
                      labelText: 'Téléphone',
                      hintText: 'Entrer votre numéro',
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Veuillez saisir un numéro de téléphone';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    value: _typeSelectionne,
                    decoration: const InputDecoration(
                      labelText: 'Type de problème',
                      border: OutlineInputBorder(),
                    ),
                    items: _typesProbleme
                        .map(
                          (type) =>
                              DropdownMenuItem(value: type, child: Text(type)),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _typeSelectionne = value);
                      }
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Description',
                      hintText: 'Décrivez votre problème ici ...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: _soumettreFormulaire,
                          icon: const Icon(Icons.send),
                          label: Text(
                            _idEnModification != null
                                ? 'Enregistrer modif.'
                                : 'Envoyer Demande',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: _reinitialiserFormulaire,
                          child: const Text('Annuler'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Demandes enregistrées (${demandes.length})',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            if (demandes.isEmpty)
              const Text('Aucune demande enregistrée pour le moment.')
            else
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: demandes.length,
                itemBuilder: (context, index) {
                  final d = demandes[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 8),
                    child: ListTile(
                      title: Text('${d.nomComplet} — ${d.typeProbleme}'),
                      subtitle: Text(
                        '${d.telephone} • ${d.statut}${d.description.isNotEmpty ? "\n${d.description}" : ""}',
                      ),
                      isThreeLine: d.description.isNotEmpty,
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            tooltip: 'Modifier',
                            onPressed: () => _preparerModification(d),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            tooltip: 'Supprimer',
                            onPressed: () => _supprimerDemande(d.id),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}
