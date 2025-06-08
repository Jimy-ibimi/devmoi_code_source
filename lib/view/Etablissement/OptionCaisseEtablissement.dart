import 'package:devmoi/controller/databaseEtablissement.dart';
import 'package:devmoi/view/Etablissement/ventejournalier.dart';
import 'package:flutter/material.dart';

class Optioncaisseetablissement extends StatefulWidget {
  final Map<String, dynamic> etablissement;
  final VoidCallback onOptionSelected;
  final List<Map<String, dynamic>> listagent;

  const Optioncaisseetablissement(
      {super.key,
      required this.etablissement,
      required this.onOptionSelected,
      required this.listagent});

  @override
  State<Optioncaisseetablissement> createState() =>
      _OptioncaisseetablissementState();
}

class _OptioncaisseetablissementState extends State<Optioncaisseetablissement> {
  bool vider = true;
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert), // Icône avec trois points verticaux
      onSelected: (String value) async {
        // Action à réaliser lorsque l'option est sélectionnée
        switch (value) {
          case "caisse etablissement":
            String message = '';
            for (var element in widget.listagent) {
              if (element["caisse"] != null &&
                  element["caisse"] > 0 &&
                  element["nom"] != null) {
                message +=
                    "Caisse agent ${element["nom"]} : ${element["caisse"]}\n";
                vider = false;
              }
            }
            if (widget.etablissement["caisse admin"] != null &&
                widget.etablissement["caisse admin"] > 0) {
              message +=
                  "Caisse admin ${widget.etablissement["proprietaire"]} : ${widget.etablissement["caisse admin"]}\n";
              vider = false;
            }

            if (!vider) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("Impossible de vider la caisse:\n$message"),
                  duration: Duration(seconds: 6),
                  backgroundColor: Colors.red,
                ),
              );
            } else {
              await DatabaseEtablissement()
                  .UpdateCaisseEtablissement(widget.etablissement["nom"])
                  .then((_) {
                widget.onOptionSelected();
              });
            }
            break;
          case "caisse admin":
            await DatabaseEtablissement()
                .UpdateCaisseProprietaire(widget.etablissement["nom"])
                .then((_) {
              widget.onOptionSelected();
            });

            break;
          case "Historique":
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return Ventejournalier(
                    etablissement: widget.etablissement,
                    key: UniqueKey(),
                  );
                },
              ),
            );
            break;
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          PopupMenuItem<String>(
            value: "caisse etablissement",
            child: Row(
              children: [
                Icon(Icons.call_to_action_outlined),
                Text(" Vider la caisse de l'etablissement"),
              ],
            ),
          ),
          PopupMenuItem<String>(
            value: "caisse admin",
            child: Row(
              children: [
                Icon(Icons.call_to_action_outlined),
                Text(" Vider votre caisse"),
              ],
            ),
          ),
          PopupMenuItem<String>(
            value: "Historique",
            child: Row(
              children: [
                Icon(Icons.history),
                Text(" Vente journalier"),
              ],
            ),
          ),
        ];
      },
    );
  }
}
