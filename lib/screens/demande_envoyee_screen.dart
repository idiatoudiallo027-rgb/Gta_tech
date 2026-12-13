import 'package:flutter/material.dart';

import '../models/demande_support.dart';
import 'assistance_screen.dart';
import 'inscription_screen.dart';
import 'login_screen.dart';
import 'mes_demandes_screen.dart';

class DemandeEnvoyeeScreen extends StatelessWidget {
  final DemandeSupport demande;
  final VoidCallback? onRetourAccueil;

  const DemandeEnvoyeeScreen({
    super.key,
    required this.demande,
    this.onRetourAccueil,
  });

  void _retourAccueil(BuildContext context) {
    if (onRetourAccueil != null) {
      onRetourAccueil!();
    } else {
      Navigator.of(context).popUntil((route) => route.isFirst);
    }
  }

  void _contacterSupport(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const AssistanceScreen()),
    );
  }

  void _seDeconnecter(BuildContext context) {
    AuthSession.deconnecter();
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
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
                'Demande Envoyée',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1D4ED8),
                ),
              ),
              const SizedBox(height: 22),
              Center(
                child: Container(
                  width: 84,
                  height: 84,
                  decoration: BoxDecoration(
                    color: const Color(0xFFDCFCE7),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFF16A34A),
                      width: 2.5,
                    ),
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    size: 48,
                    color: Color(0xFF16A34A),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                'Votre demande a bien été transmise !',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Un technicien GTA TECH examinera votre demande et vous contactera rapidement.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.5,
                  color: Color(0xFF4B5563),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 22),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFEFF6FF),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xFF93C5FD),
                    width: 1.3,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Récapitulatif de votre demande',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF1E1B8A),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Nom : ${demande.nomComplet}',
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Problème : ${demande.typeProbleme}',
                      style: const TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Description : ${demande.description.isEmpty ? 'Aucune description fournie' : demande.description}',
                      style: const TextStyle(
                        fontSize: 14.5,
                        color: Color(0xFF374151),
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () => _retourAccueil(context),
                      style: ButtonStyle(
                        backgroundColor: const WidgetStatePropertyAll<Color>(
                          Color(0xFFF38B4A),
                        ),
                        foregroundColor: const WidgetStatePropertyAll<Color>(
                          Colors.white,
                        ),
                        elevation: const WidgetStatePropertyAll<double>(0),
                        padding:
                            const WidgetStatePropertyAll<EdgeInsetsGeometry>(
                              EdgeInsets.symmetric(vertical: 14),
                            ),
                        shape: WidgetStatePropertyAll<OutlinedBorder>(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                      ),
                      child: const Text(
                        'Retour Accueil',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => _contacterSupport(context),
                      style: ButtonStyle(
                        backgroundColor: const WidgetStatePropertyAll<Color>(
                          Colors.white,
                        ),
                        foregroundColor: const WidgetStatePropertyAll<Color>(
                          Color(0xFF1D4ED8),
                        ),
                        side: const WidgetStatePropertyAll<BorderSide>(
                          BorderSide(color: Color(0xFF1D4ED8), width: 1.5),
                        ),
                        padding:
                            const WidgetStatePropertyAll<EdgeInsetsGeometry>(
                              EdgeInsets.symmetric(vertical: 14),
                            ),
                        shape: WidgetStatePropertyAll<OutlinedBorder>(
                          RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                      ),
                      child: const Text(
                        'Contacter Support',
                        style: TextStyle(
                          color: Color(0xFF1D4ED8),
                          fontWeight: FontWeight.bold,
                          fontSize: 14.5,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MesDemandesScreen(),
                    ),
                  );
                },
                style: ButtonStyle(
                  backgroundColor: const WidgetStatePropertyAll<Color>(
                    Color(0xFFEFF6FF),
                  ),
                  foregroundColor: const WidgetStatePropertyAll<Color>(
                    Color(0xFF1E1B8A),
                  ),
                  side: const WidgetStatePropertyAll<BorderSide>(
                    BorderSide(color: Color(0xFF1E1B8A), width: 1.5),
                  ),
                  padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
                    EdgeInsets.symmetric(vertical: 13),
                  ),
                  shape: WidgetStatePropertyAll<OutlinedBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
                icon: const Icon(Icons.list_alt_rounded, size: 19),
                label: const Text(
                  'Voir Mes Demandes & Rapport',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                ),
              ),
              const SizedBox(height: 14),
              ElevatedButton.icon(
                onPressed: () => _seDeconnecter(context),
                style: ButtonStyle(
                  backgroundColor: const WidgetStatePropertyAll<Color>(
                    Color(0xFFDC2626),
                  ),
                  foregroundColor: const WidgetStatePropertyAll<Color>(
                    Colors.white,
                  ),
                  elevation: const WidgetStatePropertyAll<double>(0),
                  padding: const WidgetStatePropertyAll<EdgeInsetsGeometry>(
                    EdgeInsets.symmetric(vertical: 13),
                  ),
                  shape: WidgetStatePropertyAll<OutlinedBorder>(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                ),
                icon: const Icon(Icons.logout_rounded, size: 19),
                label: const Text(
                  'Se déconnecter',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
