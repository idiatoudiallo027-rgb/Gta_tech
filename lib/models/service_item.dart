class ServiceItem {
  final String id;
  final String nom;
  final double prix;
  final String descriptionCourte;
  final List<String> details;

  ServiceItem({
    required this.id,
    required this.nom,
    required this.prix,
    required this.descriptionCourte,
    required this.details,
  });
}
