class Modeleagent {
  String nom;
  String postnom;
  String code;
  String confirmcode;
  late final bool actif;
  late final bool creerarticle;
  late final bool ajoutarticle;
  late final bool modifierarticle;
  late final bool suprarticle;
  late final bool vendre;
  late final bool voirlavente;
  late final bool voirlesventes;
  late final bool suprventes;
  late final bool decaisse;
  late final bool engager;
  late final bool supragent;
  late final bool modifagent;
  late final bool voiragent;
  String idetablissement;
  String etablissement;

  Modeleagent(
      {required this.nom,
      required this.postnom,
      required this.code,
      required this.confirmcode,
      required this.actif,
      required this.ajoutarticle,
      required this.creerarticle,
      required this.decaisse,
      required this.engager,
      required this.vendre,
      required this.etablissement,
      required this.idetablissement,
      required this.modifierarticle,
      required this.suprarticle,
      required this.suprventes,
      required this.supragent,
      required this.modifagent,
      required this.voiragent,
      required this.voirlavente,
      required this.voirlesventes});
}
