import 'package:devmoi/modele/ModeleAgent.dart';
import 'package:devmoi/view/Etablissement/ViewAgent/FormulaireUpgradeAgent.dart';
import 'package:devmoi/view/Etablissement/ViewAgent/ViewCaisse.dart';
import 'package:devmoi/view/Etablissement/ViewAgent/caisseagent.dart';
import 'package:devmoi/view/Etablissement/ViewAgent/supprimeragent.dart';
import 'package:flutter/material.dart';

class Optionagent extends StatefulWidget {
  final Map<String, dynamic> etablissement;
  final Map<String, dynamic> agent;
  final Modeleagent acces;
  final List<Map<String, dynamic>> listeagent;
  final VoidCallback onOptionSelected;

  const Optionagent({
    super.key,
    required this.agent,
    required this.etablissement,
    required this.acces,
    required this.listeagent,
    required this.onOptionSelected,
  });

  @override
  State<Optionagent> createState() => _OptionagentState();
}

class _OptionagentState extends State<Optionagent> {
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert), // Icône avec trois points verticaux
      onSelected: (String value) async {
        switch (value) {
          case "supprimer":
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Supprimeragent(
                  nompharmacie: widget.etablissement,
                  modifie: widget.agent,
                  onOptionSelected: widget.onOptionSelected,
                ),
              ),
            );
            break;
          case "modifier":
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => FormulaireaUpdateAgent(
                  etablissement: widget.etablissement,
                  modifie: widget.agent,
                  acces: widget.acces,
                  lstagent: widget.listeagent,
                  onOptionSelected: widget.onOptionSelected,
                ),
              ),
            );
            break;
          case "caisse":
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Caisseagent(
                  acces: widget.acces,
                  etablissement: widget.etablissement,
                  modifie: widget.agent,
                  onOptionSelected: widget.onOptionSelected,
                ),
              ),
            );
            break;
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          if (widget.acces.supragent == true)
            PopupMenuItem<String>(
              value: "supprimer",
              child: Row(
                children: [
                  Icon(Icons.delete),
                  Text("  Supprimer ${widget.agent["nom"]}")
                ],
              ),
            ),
          if (widget.acces.modifagent == true)
            PopupMenuItem<String>(
              value: "modifier",
              child: Row(
                children: [
                  Icon(Icons.edit),
                  Text(" Modifier ${widget.agent["nom"]}")
                ],
              ),
            ),
          if (widget.acces.decaisse == true ||
              widget.acces.nom == widget.agent["nom"].toString())
            PopupMenuItem<String>(
              value: "caisse",
              child: Row(
                children: [
                  Icon(Icons.call_to_action_outlined),
                  Text(" voir la caisse")
                ],
              ),
            ),
        ];
      },
    );
  }
}
