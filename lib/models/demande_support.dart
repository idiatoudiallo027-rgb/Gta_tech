class DemandeSupport {
  final String id;
  String nomComplet;
  String email;
  String telephone;
  String typeProbleme;
  String description;
  String statut;

  DemandeSupport({
    required this.id,
    required this.nomComplet,
    required this.email,
    required this.telephone,
    required this.typeProbleme,
    required this.description,
    this.statut = 'En attente',
  });
}
