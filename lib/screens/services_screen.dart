import 'package:flutter/material.dart';

import '../models/service_item.dart';
import 'diagnostic_screen.dart';
import 'faire_demande_screen.dart';
import 'service_detail_screen.dart';

class _ServiceOption {
  final ServiceItem item;
  final String prixAffichage;
  final IconData icone;
  final Color couleurIcone;
  final Color fondIcone;
  final String? imageUrl;

  const _ServiceOption({
    required this.item,
    required this.prixAffichage,
    required this.icone,
    required this.couleurIcone,
    required this.fondIcone,
    this.imageUrl,
  });
}

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({super.key});

  static final List<_ServiceOption> _services = [
    _ServiceOption(
      item: ServiceItem(
        id: 'srv-1',
        nom: 'Suppression Virus',
        prix: 25,
        descriptionCourte: 'Nettoyage complet et sécurisation PC',
        details: [
          'Analyse approfondie contre virus, malwares et spywares',
          'Suppression des programmes indésirables et extensions suspectes',
          'Vérification de la sécurité système et conseils de prévention',
        ],
      ),
      prixAffichage: '\$25',
      icone: Icons.gpp_bad_rounded,
      couleurIcone: Color(0xFF2563EB),
      fondIcone: Color(0xFFDBEAFE),
    ),
    _ServiceOption(
      item: ServiceItem(
        id: 'srv-2',
        nom: 'Reparation Windows',
        prix: 40,
        descriptionCourte: 'Correction système, erreurs et démarrage',
        details: [
          'Réparation des fichiers système et erreurs de démarrage',
          'Résolution des écrans bleus, blocages et mises à jour ratées',
          'Vérification de la stabilité générale de Windows',
        ],
      ),
      prixAffichage: '\$40',
      icone: Icons.window_rounded,
      couleurIcone: Color(0xFF0284C7),
      fondIcone: Color(0xFFE0F2FE),
    ),
    _ServiceOption(
      item: ServiceItem(
        id: 'srv-3',
        nom: 'Optimisation',
        prix: 30,
        descriptionCourte: 'Accélération du PC et nettoyage disque',
        details: [
          'Nettoyage des fichiers temporaires et caches inutiles',
          'Optimisation des applications au démarrage',
          'Amélioration de la réactivité globale de l\'ordinateur',
        ],
      ),
      prixAffichage: '\$30',
      icone: Icons.speed_rounded,
      couleurIcone: Color(0xFF1D4ED8),
      fondIcone: Color(0xFFDBEAFE),
    ),
    _ServiceOption(
      item: ServiceItem(
        id: 'srv-4',
        nom: 'Récupération données',
        prix: 60,
        descriptionCourte: 'Restauration de fichiers importants',
        details: [
          'Diagnostic du disque ou support de stockage concerné',
          'Tentative de récupération des documents, photos et dossiers',
          'Transfert sécurisé des fichiers récupérés',
        ],
      ),
      prixAffichage: '\$60',
      icone: Icons.folder_copy_rounded,
      couleurIcone: Color(0xFF3B82F6),
      fondIcone: Color(0xFFEFF6FF),
    ),
    _ServiceOption(
      item: ServiceItem(
        id: 'srv-5',
        nom: 'Installations',
        prix: 20,
        descriptionCourte: 'Logiciels, pilotes et configuration',
        details: [
          'Installation et configuration de logiciels essentiels',
          'Mise à jour des pilotes (affichage, audio, réseau, imprimante)',
          'Vérification du bon fonctionnement après installation',
        ],
      ),
      prixAffichage: '\$20',
      icone: Icons.download_rounded,
      couleurIcone: Color(0xFF1E40AF),
      fondIcone: Color(0xFFDBEAFE),
    ),
  ];

  Widget _buildLeadingVisual(_ServiceOption service) {
    if (service.imageUrl != null && service.imageUrl!.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: SizedBox(
          width: 42,
          height: 42,
          child: Image.network(
            service.imageUrl!,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                _buildIconBadge(service),
          ),
        ),
      );
    }
    return _buildIconBadge(service);
  }

  Widget _buildIconBadge(_ServiceOption service) {
    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: service.fondIcone,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(service.icone, color: service.couleurIcone, size: 26),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                  color: Color(0xFF1E3A8A),
                  letterSpacing: 0.6,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Nos Services',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF1A0066),
                ),
              ),
              const SizedBox(height: 18),
              ..._services.map((service) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Material(
                    color: const Color(0xFFF3F4F6),
                    borderRadius: BorderRadius.circular(16),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                ServiceDetailScreen(service: service.item),
                          ),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        child: Row(
                          children: [
                            _buildLeadingVisual(service),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    service.item.nom,
                                    style: const TextStyle(
                                      fontSize: 16.5,
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF111827),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    service.item.descriptionCourte,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: Color(0xFF4B5563),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              service.prixAffichage,
                              style: const TextStyle(
                                fontSize: 26,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFFF38B4A),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 12),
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
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2563EB),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text(
                        'Diagnostic',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15.5,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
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
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF38B4A),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(vertical: 15),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text(
                        'Faire demande',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 15.5,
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
    );
  }
}
