import 'package:devmoi/controller/auth.dart';

class Modeleetablissement {
  String nom;
  String adresse;
  String proprietaire;
  String email = Auth().currentUser!.email.toString();
  String rccm;
  String telephone;

  Modeleetablissement({
    required this.adresse,
    required this.nom,
    required this.rccm,
    required this.proprietaire,
    required this.telephone,
  });
}
