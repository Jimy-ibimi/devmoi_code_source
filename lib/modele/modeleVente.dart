class Modelevente {
  String vendeur;
  String client;
  List<Map<String, dynamic>> articles;

  Modelevente({
    required this.articles,
    required this.client,
    required this.vendeur,
  });
}
