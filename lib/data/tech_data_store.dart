import '../models/demande_support.dart';
import '../models/service_item.dart';

class TechDataStore {
  static final List<ServiceItem> services = [
    ServiceItem(
      id: 'srv-1',
      nom: 'Suppression Virus',
      prix: 25.0,
      descriptionCourte: 'Nettoyage complet et sécurisation PC',
      details: ['Analyse', 'Suppression Malware', 'Antivirus', 'Conseils'],
    ),
    ServiceItem(
      id: 'srv-2',
      nom: 'Réparation Windows',
      prix: 40.0,
      descriptionCourte: 'Correction système, erreurs et démarrage',
      details: [
        'Diagnostic système',
        'Réparation fichiers',
        'Mises à jour',
        'Tests',
      ],
    ),
    ServiceItem(
      id: 'srv-3',
      nom: 'Optimisation',
      prix: 30.0,
      descriptionCourte: 'Accélération du PC et nettoyage disque',
      details: [
        'Nettoyage fichiers',
        'Gestion démarrage',
        'Réglages performances',
      ],
    ),
    ServiceItem(
      id: 'srv-4',
      nom: 'Récupération données',
      prix: 60.0,
      descriptionCourte: 'Restauration de fichiers importants',
      details: ['Analyse disque', 'Extraction sécurisée', 'Sauvegarde'],
    ),
    ServiceItem(
      id: 'srv-5',
      nom: 'Installations',
      prix: 20.0,
      descriptionCourte: 'Logiciels, pilotes et configuration',
      details: [
        'Pilotes à jour',
        'Suite bureautique',
        'Configuration initiale',
      ],
    ),
  ];

  static final List<DemandeSupport> demandes = [
    DemandeSupport(
      id: 'dem-1',
      nomComplet: 'Diallo Mamadou',
      email: 'mamadou.diallo@exemple.ca',
      telephone: '514-555-0199',
      typeProbleme: 'Lent',
      description: 'Connexion lente et démarrage long sur le portable.',
      statut: 'En cours',
    ),
  ];

  static void ajouterDemande(DemandeSupport demande) {
    demandes.insert(0, demande);
  }

  static void modifierDemande(String id, DemandeSupport nouvelleDemande) {
    final index = demandes.indexWhere((d) => d.id == id);
    if (index != -1) {
      demandes[index] = nouvelleDemande;
    }
  }

  static void supprimerDemande(String id) {
    demandes.removeWhere((d) => d.id == id);
  }
}
