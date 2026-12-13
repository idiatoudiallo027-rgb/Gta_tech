import 'package:flutter/foundation.dart';

class DemandeSupport {
  final String id;
  final String nomComplet;
  final String email;
  final String telephone;
  final String typeProbleme;
  final String description;
  final String statut;

  const DemandeSupport({
    this.id = '',
    required this.nomComplet,
    this.email = '',
    this.telephone = '',
    required this.typeProbleme,
    required this.description,
    this.statut = 'En attente',
  });

  DemandeSupport copyWith({
    String? id,
    String? nomComplet,
    String? email,
    String? telephone,
    String? typeProbleme,
    String? description,
    String? statut,
  }) {
    return DemandeSupport(
      id: id ?? this.id,
      nomComplet: nomComplet ?? this.nomComplet,
      email: email ?? this.email,
      telephone: telephone ?? this.telephone,
      typeProbleme: typeProbleme ?? this.typeProbleme,
      description: description ?? this.description,
      statut: statut ?? this.statut,
    );
  }
}

class DemandesStore extends ChangeNotifier {
  DemandesStore._();
  static final DemandesStore instance = DemandesStore._();

  final List<DemandeSupport> _demandes = [];

  List<DemandeSupport> get demandes => List.unmodifiable(_demandes);

  int get totalDemandes => _demandes.length;

  Map<String, int> get rapportParProbleme {
    final Map<String, int> stats = {};
    for (final d in _demandes) {
      stats[d.typeProbleme] = (stats[d.typeProbleme] ?? 0) + 1;
    }
    return stats;
  }

  void ajouter(DemandeSupport demande) {
    _demandes.insert(0, demande);
    notifyListeners();
  }

  void modifier(int index, DemandeSupport nouvelleDemande) {
    if (index < 0 || index >= _demandes.length) return;
    _demandes[index] = nouvelleDemande;
    notifyListeners();
  }

  void supprimer(int index) {
    if (index < 0 || index >= _demandes.length) return;
    _demandes.removeAt(index);
    notifyListeners();
  }
}
