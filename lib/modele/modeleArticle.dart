class ModeleArticle {
  String nom;
  String description;
  double prix;
  int quantite;
  DateTime dateExpiration;

  // Constructeur
  ModeleArticle({
    required this.nom,
    required this.description,
    required this.prix,
    required this.quantite,
    required this.dateExpiration,
  });
}
