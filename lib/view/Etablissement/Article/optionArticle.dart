import 'package:devmoi/modele/ModeleAgent.dart';
import 'package:devmoi/view/Etablissement/Article/BoiteDeDialoginfo.dart';
import 'package:devmoi/view/Etablissement/Article/achatarticles.dart';
import 'package:devmoi/view/Etablissement/Article/modifierarticle.dart';
import 'package:devmoi/view/Etablissement/Article/supprimerarticle.dart';
import 'package:flutter/material.dart';

class OptionsButton extends StatefulWidget {
  final Map<String, dynamic> etablissement;
  final Map<String, dynamic> article;
  final VoidCallback onOptionSelected;
  final Modeleagent acces;
  final List<Map<String, dynamic>> articles;

  const OptionsButton({
    super.key,
    required this.article,
    required this.etablissement,
    required this.onOptionSelected,
    required this.acces,
    required this.articles,
  });

  @override
  State<OptionsButton> createState() => _OptionsButtonState();
}

class _OptionsButtonState extends State<OptionsButton> {
  late Modeleagent agent; // Déclaration de agent comme late

  @override
  void initState() {
    super.initState();
    agent = Modeleagent(
      nom: widget.acces.nom,
      postnom: "",
      code: "",
      confirmcode: "",
      actif: widget.acces.actif,
      ajoutarticle: widget.acces.ajoutarticle,
      creerarticle: widget.acces.creerarticle,
      decaisse: widget.acces.decaisse,
      engager: widget.acces.engager,
      vendre: widget.acces.vendre,
      etablissement: widget.etablissement["nom"],
      idetablissement: widget.etablissement["email"],
      modifierarticle: widget.acces.modifierarticle,
      suprarticle: widget.acces.suprarticle,
      suprventes: widget.acces.suprventes,
      supragent: widget.acces.supragent,
      modifagent: widget.acces.modifagent,
      voiragent: widget.acces.voiragent,
      voirlavente: widget.acces.voirlavente,
      voirlesventes: widget.acces.voirlesventes,
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert), // Icône avec trois points verticaux
      onSelected: (String value) async {
        switch (value) {
          case "supprimer":
            if (agent.suprarticle == true) {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Supprimerarticle(
                      onOptionSelected: widget.onOptionSelected,
                      etablissement: widget.etablissement,
                      modifie: widget.article,
                    ),
                  ));
            } else {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text("Vous n'avez pas le droit de supprimer"),
              ));
            }
            break;
          case "detail":
            await showMyDialogInfodemedicine(context, widget.article).then((_) {
              widget.onOptionSelected();
            });
            break;
          case "acheter":
            if (agent.ajoutarticle == true) {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Achatarticles(
                      onOptionSelected: widget.onOptionSelected,
                      etablissement: widget.etablissement,
                      modifie: widget.article,
                    ),
                  ));
            } else {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text("Vous n'avez pas le droit d'acheter"),
              ));
            }
            break;
          case "modifier":
            if (agent.modifierarticle == true) {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Modifierarticle(
                      etablissement: widget.etablissement,
                      modifie: widget.article,
                      articles: widget.articles,
                    ),
                  )).then((_) {
                widget.onOptionSelected();
              });
            } else {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text("Vous n'avez pas le droit de modifier"),
              ));
            }
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          if (agent.suprarticle)
            PopupMenuItem<String>(
              value: "supprimer",
              child: Row(
                children: [
                  Icon(Icons.delete),
                  Text("  Supprimer ${widget.article["nom"]}")
                ],
              ),
            ),
          PopupMenuItem<String>(
            value: "detail",
            child: Row(
              children: [
                Icon(Icons.info_outline),
                Text("  Détail sur ${widget.article["nom"]}")
              ],
            ),
          ),
          if (agent.ajoutarticle)
            PopupMenuItem<String>(
              value: "acheter",
              child: Row(
                children: [
                  Icon(Icons.add),
                  Text(" Acheter ${widget.article["nom"]}")
                ],
              ),
            ),
          if (agent.modifierarticle)
            PopupMenuItem<String>(
              value: "modifier",
              child: Row(
                children: [
                  Icon(Icons.edit),
                  Text(" Modifier ${widget.article["nom"]}")
                ],
              ),
            ),
        ];
      },
    );
  }
}
