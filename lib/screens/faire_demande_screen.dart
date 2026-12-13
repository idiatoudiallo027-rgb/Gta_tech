import 'package:flutter/material.dart';

import '../models/demande_support.dart';
import 'demande_envoyee_screen.dart';

class FaireDemandeScreen extends StatefulWidget {
  final String? problemeInitial;

  const FaireDemandeScreen({super.key, this.problemeInitial});

  @override
  State<FaireDemandeScreen> createState() => _FaireDemandeScreenState();
}

class _FaireDemandeScreenState extends State<FaireDemandeScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _emailController = TextEditingController();
  final _telephoneController = TextEditingController();
  final _descriptionController = TextEditingController();

  static const List<String> _typesProbleme = [
    'Suppression Virus',
    'Reparation Windows',
    'Optimisation',
    'Récupération données',
    'Installations',
    'Lent',
    'Ecran Blue',
    'Dépannage Urgent',
  ];

  String? _problemeSelectionne;

  @override
  void initState() {
    super.initState();
    final initial = widget.problemeInitial?.trim();
    if (initial != null && initial.isNotEmpty) {
      if (_typesProbleme.contains(initial)) {
        _problemeSelectionne = initial;
      } else {
        _descriptionController.text = initial;
      }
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
    _formKey.currentState?.reset();
    _nomController.clear();
    _emailController.clear();
    _telephoneController.clear();
    _descriptionController.clear();
    setState(() {
      _problemeSelectionne = null;
    });
  }

  void _soumettreDemande() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    final nom = _nomController.text.trim();
    final email = _emailController.text.trim();
    final telephone = _telephoneController.text.trim();
    final probleme = _problemeSelectionne ?? 'Non précisé';
    final description = _descriptionController.text.trim();

    final nouvelleDemande = DemandeSupport(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      nomComplet: nom,
      email: email,
      telephone: telephone,
      typeProbleme: probleme,
      description: description,
    );

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => DemandeEnvoyeeScreen(
          demande: nouvelleDemande,
          onRetourAccueil: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
        ),
      ),
    );
  }

  InputDecoration _champDecoration({required String hintText}) {
    return InputDecoration(
      hintText: hintText,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFF93C5FD), width: 1.3),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Color(0xFF1D4ED8), width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.4),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: const BorderSide(color: Colors.redAccent, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final optionsProbleme = <String>{
      ..._typesProbleme,
      if (_problemeSelectionne != null) _problemeSelectionne!,
    }.toList();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'GTA TECH',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF1A0066),
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Faire une demande',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1D4ED8),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Nom et Prénom',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14.5,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _nomController,
                  textInputAction: TextInputAction.next,
                  decoration: _champDecoration(hintText: 'Entrer votre nom'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Veuillez entrer votre nom et prénom.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                const Text(
                  'Email adresse',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14.5,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: _champDecoration(hintText: 'Entrer email'),
                ),
                const SizedBox(height: 14),
                const Text(
                  'Téléphone',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14.5,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _telephoneController,
                  keyboardType: TextInputType.phone,
                  textInputAction: TextInputAction.next,
                  decoration: _champDecoration(hintText: 'Entrer votre numéro'),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Veuillez entrer un numéro de téléphone.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                const Text(
                  'Type de problème',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14.5,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 6),
                DropdownButtonFormField<String>(
                  initialValue: _problemeSelectionne,
                  hint: const Text('Sélectionnez'),
                  decoration: _champDecoration(hintText: 'Sélectionnez'),
                  borderRadius: BorderRadius.circular(18),
                  items: optionsProbleme
                      .map(
                        (item) => DropdownMenuItem<String>(
                          value: item,
                          child: Text(item),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      _problemeSelectionne = value;
                    });
                  },
                ),
                const SizedBox(height: 14),
                const Text(
                  'Description',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14.5,
                    color: Color(0xFF111827),
                  ),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 4,
                  decoration: _champDecoration(
                    hintText: 'Décrivez votre problème ici ...',
                  ),
                ),
                const SizedBox(height: 22),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: ElevatedButton.icon(
                        onPressed: _soumettreDemande,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF38B4A),
                          foregroundColor: Colors.white,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            vertical: 14,
                            horizontal: 14,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        icon: const Icon(Icons.send_rounded, size: 19),
                        label: const Text(
                          'Envoyer Demande',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: OutlinedButton(
                        onPressed: _reinitialiserFormulaire,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF1D4ED8),
                          side: const BorderSide(
                            color: Color(0xFF60A5FA),
                            width: 1.5,
                          ),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(24),
                          ),
                        ),
                        child: const Text(
                          'Annuler',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
