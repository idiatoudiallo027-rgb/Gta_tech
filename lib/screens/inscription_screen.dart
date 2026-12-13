import 'dart:convert';
import 'dart:html' as html;

import 'package:flutter/material.dart';

import 'main_navigation_screen.dart';

class CompteUtilisateur {
  final String nomComplet;
  final String email;
  final String motDePasse;

  const CompteUtilisateur({
    required this.nomComplet,
    required this.email,
    required this.motDePasse,
  });

  Map<String, dynamic> toJson() {
    return {'nomComplet': nomComplet, 'email': email, 'motDePasse': motDePasse};
  }

  factory CompteUtilisateur.fromJson(Map<String, dynamic> json) {
    return CompteUtilisateur(
      nomComplet: (json['nomComplet'] ?? '').toString(),
      email: (json['email'] ?? '').toString(),
      motDePasse: (json['motDePasse'] ?? '').toString(),
    );
  }
}

class AuthSession {
  static const String _storageKey = 'gta_tech_comptes_v1';
  static final List<CompteUtilisateur> comptes = [];
  static CompteUtilisateur? utilisateurConnecte;
  static bool _chargeDepuisStockage = false;

  static void _chargerComptesSiBesoin() {
    if (_chargeDepuisStockage) return;
    _chargeDepuisStockage = true;

    try {
      final brut = html.window.localStorage[_storageKey];
      if (brut != null && brut.isNotEmpty) {
        final decoded = jsonDecode(brut);
        if (decoded is List) {
          comptes
            ..clear()
            ..addAll(
              decoded.whereType().map(
                (item) =>
                    CompteUtilisateur.fromJson(Map<String, dynamic>.from(item)),
              ),
            );
        }
      }
    } catch (_) {
      // Ignore les erreurs d'accès au stockage si indisponible
    }
  }

  static void _sauvegarderComptes() {
    try {
      final encodage = jsonEncode(comptes.map((c) => c.toJson()).toList());
      html.window.localStorage[_storageKey] = encodage;
    } catch (_) {
      // Ignore les erreurs d'écriture si indisponible
    }
  }

  static void inscrire({
    required String nomComplet,
    required String email,
    required String motDePasse,
  }) {
    _chargerComptesSiBesoin();
    final emailNormalise = email.trim().toLowerCase();
    comptes.removeWhere((c) => c.email.toLowerCase() == emailNormalise);

    final nouveau = CompteUtilisateur(
      nomComplet: nomComplet.trim(),
      email: email.trim(),
      motDePasse: motDePasse,
    );

    comptes.add(nouveau);
    utilisateurConnecte = nouveau;
    _sauvegarderComptes();
  }

  static bool connecter({required String email, required String motDePasse}) {
    _chargerComptesSiBesoin();
    final emailNormalise = email.trim().toLowerCase();

    for (final compte in comptes) {
      if (compte.email.toLowerCase() == emailNormalise &&
          compte.motDePasse == motDePasse) {
        utilisateurConnecte = compte;
        return true;
      }
    }
    return false;
  }

  static void deconnecter() {
    utilisateurConnecte = null;
  }
}

class InscriptionScreen extends StatefulWidget {
  const InscriptionScreen({super.key});

  @override
  State<InscriptionScreen> createState() => _InscriptionScreenState();
}

class _InscriptionScreenState extends State<InscriptionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _emailController = TextEditingController();
  final _mdpController = TextEditingController();
  final _confirmationController = TextEditingController();
  bool _masquerMdp = true;

  @override
  void dispose() {
    _nomController.dispose();
    _emailController.dispose();
    _mdpController.dispose();
    _confirmationController.dispose();
    super.dispose();
  }

  void _creerCompte() {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    AuthSession.inscrire(
      nomComplet: _nomController.text,
      email: _emailController.text,
      motDePasse: _mdpController.text,
    );

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const MainNavigationScreen()),
      (route) => false,
    );
  }

  InputDecoration _decoration(String hint, {IconData? icone}) {
    return InputDecoration(
      hintText: hint,
      prefixIcon: icone != null
          ? Icon(icone, color: const Color(0xFF1D4ED8))
          : null,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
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
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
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
                    color: Color(0xFF1E1B8A),
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Créer un compte',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF1D4ED8),
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Nom complet',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _nomController,
                  textInputAction: TextInputAction.next,
                  decoration: _decoration(
                    'Entrer votre nom complet',
                    icone: Icons.person_outline,
                  ),
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? 'Veuillez entrer votre nom.'
                      : null,
                ),
                const SizedBox(height: 14),
                const Text(
                  'Adresse courriel',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  decoration: _decoration(
                    'Entrer votre email',
                    icone: Icons.email_outlined,
                  ),
                  validator: (v) {
                    if (v == null || v.trim().isEmpty || !v.contains('@')) {
                      return 'Veuillez entrer une adresse email valide.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                const Text(
                  'Mot de passe',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _mdpController,
                  obscureText: _masquerMdp,
                  textInputAction: TextInputAction.next,
                  decoration:
                      _decoration(
                        'Créer un mot de passe',
                        icone: Icons.lock_outline,
                      ).copyWith(
                        suffixIcon: IconButton(
                          icon: Icon(
                            _masquerMdp
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: const Color(0xFF6B7280),
                          ),
                          onPressed: () =>
                              setState(() => _masquerMdp = !_masquerMdp),
                        ),
                      ),
                  validator: (v) {
                    if (v == null || v.length < 4) {
                      return 'Minimum 4 caractères.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 14),
                const Text(
                  'Confirmer le mot de passe',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                ),
                const SizedBox(height: 6),
                TextFormField(
                  controller: _confirmationController,
                  obscureText: _masquerMdp,
                  decoration: _decoration(
                    'Confirmer le mot de passe',
                    icone: Icons.lock_reset,
                  ),
                  validator: (v) {
                    if (v != _mdpController.text) {
                      return 'Les mots de passe ne correspondent pas.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 22),
                ElevatedButton(
                  onPressed: _creerCompte,
                  style: ButtonStyle(
                    backgroundColor: const WidgetStatePropertyAll<Color>(
                      Color(0xFFF38B4A),
                    ),
                    foregroundColor: const WidgetStatePropertyAll<Color>(
                      Colors.white,
                    ),
                    elevation: const WidgetStatePropertyAll<double>(0),
                    padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
                      EdgeInsets.symmetric(vertical: 14),
                    ),
                    shape: WidgetStatePropertyAll<OutlinedBorder>(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                    ),
                  ),
                  child: const Text(
                    "S'inscrire et accéder à l'accueil",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15.5,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text(
                    "J'ai déjà un compte — Se connecter",
                    style: TextStyle(
                      color: Color(0xFF1D4ED8),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
