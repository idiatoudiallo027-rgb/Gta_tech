import 'package:flutter/material.dart';

import 'faire_demande_screen.dart';

class _ProblemeOption {
  final String label;
  final IconData icone;
  final Color couleurIcone;
  final Color fondIcone;

  const _ProblemeOption({
    required this.label,
    required this.icone,
    required this.couleurIcone,
    required this.fondIcone,
  });
}

class DiagnosticScreen extends StatefulWidget {
  const DiagnosticScreen({super.key});

  @override
  State<DiagnosticScreen> createState() => _DiagnosticScreenState();
}

class _DiagnosticScreenState extends State<DiagnosticScreen> {
  static const int _totalEtapes = 4;
  int _etapeActuelle = 1;
  String? _problemeSelectionne;
  String? _urgenceSelectionnee;

  static const List<_ProblemeOption> _problemes = [
    _ProblemeOption(
      label: 'Windows',
      icone: Icons.window_rounded,
      couleurIcone: Color(0xFF0284C7),
      fondIcone: Color(0xFFE0F2FE),
    ),
    _ProblemeOption(
      label: 'Virus',
      icone: Icons.gpp_bad_rounded,
      couleurIcone: Color(0xFF2563EB),
      fondIcone: Color(0xFFDBEAFE),
    ),
    _ProblemeOption(
      label: 'Lent',
      icone: Icons.speed_rounded,
      couleurIcone: Color(0xFF16A34A),
      fondIcone: Color(0xFFDCFCE7),
    ),
    _ProblemeOption(
      label: 'Ecran Blue',
      icone: Icons.desktop_windows_rounded,
      couleurIcone: Color(0xFF1D4ED8),
      fondIcone: Color(0xFFDBEAFE),
    ),
  ];

  static const List<String> _urgences = [
    'Aujourd\'hui (Urgent)',
    'Sous 48 heures',
    'Cette semaine',
  ];

  void _onRetour() {
    if (_etapeActuelle > 1) {
      setState(() {
        _etapeActuelle--;
      });
    } else if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }

  void _onSuivant() {
    if (_etapeActuelle == 1 && _problemeSelectionne == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Sélectionne un problème avant de continuer.'),
        ),
      );
      return;
    }

    if (_etapeActuelle < _totalEtapes) {
      setState(() {
        _etapeActuelle++;
      });
    } else {
      final resume = _urgenceSelectionnee != null
          ? '$_problemeSelectionne — $_urgenceSelectionnee'
          : (_problemeSelectionne ?? 'Diagnostic rapide');

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FaireDemandeScreen(problemeInitial: resume),
        ),
      );
    }
  }

  Widget _buildEtapeContenu() {
    switch (_etapeActuelle) {
      case 1:
        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _problemes.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 1.05,
          ),
          itemBuilder: (context, index) {
            final item = _problemes[index];
            final estSelectionne = _problemeSelectionne == item.label;

            return Material(
              color: estSelectionne ? const Color(0xFFEFF6FF) : Colors.white,
              borderRadius: BorderRadius.circular(18),
              child: InkWell(
                borderRadius: BorderRadius.circular(18),
                onTap: () {
                  setState(() {
                    _problemeSelectionne = item.label;
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: estSelectionne
                          ? const Color(0xFF1D4ED8)
                          : const Color(0xFF93C5FD),
                      width: estSelectionne ? 2.2 : 1.3,
                    ),
                  ),
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: item.fondIcone,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Icon(
                          item.icone,
                          color: item.couleurIcone,
                          size: 32,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        item.label,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF111827),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );

      case 2:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: _urgences.map((urgence) {
            final selectionne = _urgenceSelectionnee == urgence;
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: OutlinedButton(
                onPressed: () {
                  setState(() {
                    _urgenceSelectionnee = urgence;
                  });
                },
                style: OutlinedButton.styleFrom(
                  backgroundColor: selectionne
                      ? const Color(0xFFEFF6FF)
                      : Colors.white,
                  side: BorderSide(
                    color: selectionne
                        ? const Color(0xFF1D4ED8)
                        : const Color(0xFF93C5FD),
                    width: selectionne ? 2 : 1.2,
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 16,
                    horizontal: 18,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      urgence,
                      style: const TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF111827),
                      ),
                    ),
                    if (selectionne)
                      const Icon(Icons.check_circle, color: Color(0xFF1D4ED8)),
                  ],
                ),
              ),
            );
          }).toList(),
        );

      case 3:
        return Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFFF3F4F6),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFF93C5FD)),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Vérifications conseillées avant intervention :',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1E1B8A),
                ),
              ),
              SizedBox(height: 10),
              Text('• Sauvegarde tes fichiers importants si possible.'),
              SizedBox(height: 6),
              Text('• Note tout message d\'erreur ou code affiché à l\'écran.'),
              SizedBox(height: 6),
              Text('• Garde ton chargeur à portée de main pour un portable.'),
            ],
          ),
        );

      default:
        return Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFFEFF6FF),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: const Color(0xFF2563EB), width: 1.5),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Résumé de ton diagnostic',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1E1B8A),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Problème : ${_problemeSelectionne ?? "Non précisé"}',
                style: const TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Délai souhaité : ${_urgenceSelectionnee ?? "Standard"}',
                style: const TextStyle(
                  fontSize: 15.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Clique sur "Suivant" pour envoyer ta demande à GTA TECH.',
                style: TextStyle(fontSize: 14, color: Color(0xFF374151)),
              ),
            ],
          ),
        );
    }
  }

  String _titreEtape() {
    switch (_etapeActuelle) {
      case 1:
        return 'Quel est le problème ?';
      case 2:
        return 'Quel est ton délai souhaité ?';
      case 3:
        return 'Préparation du dépannage';
      default:
        return 'Confirmation du diagnostic';
    }
  }

  @override
  Widget build(BuildContext context) {
    final progression = _etapeActuelle / _totalEtapes;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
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
              const SizedBox(height: 4),
              const Text(
                'Diagnostic rapide',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFFF38B4A),
                ),
              ),
              const SizedBox(height: 12),
              Text(
                _titreEtape(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1F2937),
                ),
              ),
              const SizedBox(height: 14),
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: LinearProgressIndicator(
                  value: progression,
                  minHeight: 10,
                  backgroundColor: const Color(0xFF93C5FD),
                  valueColor: const AlwaysStoppedAnimation<Color>(
                    Color(0xFF1D4ED8),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Etape $_etapeActuelle sur $_totalEtapes',
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF111827),
                ),
              ),
              const SizedBox(height: 18),
              _buildEtapeContenu(),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _onRetour,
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
                      icon: const Icon(Icons.arrow_back, size: 19),
                      label: const Text(
                        'Retour',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: _onSuivant,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1D4ED8),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      icon: const Text(
                        'Suivant',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      label: const Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
