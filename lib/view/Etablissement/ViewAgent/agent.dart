import 'package:devmoi/controller/auth.dart';
import 'package:devmoi/controller/databaseAgent.dart';
import 'package:devmoi/controller/databaseEtablissement.dart';
import 'package:devmoi/modele/ModeleAgent.dart';
import 'package:devmoi/modele/modeleconnexion.dart';
import 'package:devmoi/view/Etablissement/OptionCaisseEtablissement.dart';
import 'package:devmoi/view/Etablissement/ViewAgent/optionAgent.dart';
import 'package:flutter/material.dart';

class Agent extends StatefulWidget {
  Map<String, dynamic> Etablissement;
  final acces;

  Agent({super.key, required this.Etablissement, required this.acces});

  @override
  State<Agent> createState() => _AgentState();
}

class _AgentState extends State<Agent> {
  List<Map<String, dynamic>> nomsDocuments = [];
  Map<String, dynamic> oneagent = {};
  bool _loading = true;
  Modeleagent? agent;

  @override
  void initState() {
    super.initState();
    fetchangents();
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
      etablissement: widget.Etablissement["nom"],
      idetablissement: widget.Etablissement["email"],
      modifierarticle: widget.acces.modifierarticle,
      suprarticle: widget.acces.suprarticle,
      suprventes: widget.acces.suprventes,
      supragent: widget.acces.supragent,
      modifagent: widget.acces.modifagent,
      voiragent: widget.acces.voiragent,
      voirlavente: widget.acces.voirlavente,
      voirlesventes: widget.acces.voirlesventes,
    );
    if (agent!.voiragent == false) {
      fetchOneAgents();
    }
    fetchetablissement();
  }

  void changeloading() {
    setState(() {
      _loading = false;
    });
  }

  Future<void> fetchangents() async {
    try {
      // Attendez les données de la base de données
      List<Map<String, dynamic>> result =
          await Databaseagent().fetchAgent(widget.Etablissement);
      setState(() {
        nomsDocuments = result; // Mettez à jour la liste
      });
      changeloading();
    } catch (e) {
      print('Erreur lors de la récupération des données ici : $e');
    }
  }

  Future<void> fetchetablissement() async {
    Modeleconnexion connect = Modeleconnexion(
      emailetablissement: widget.Etablissement["email"],
      motdepasse: "",
      nometablissement: widget.Etablissement["nom"],
      nomagent: "",
      postnomagent: "",
    );
    var etat = await DatabaseEtablissement().getEtablissementParNom(connect);
    setState(() {
      widget.Etablissement = etat!;
    });
  }

  Future<void> fetchOneAgents() async {
    try {
      // Attendez les données de la base de données
      Map<String, dynamic>? result = await Databaseagent()
          .findFirstAgentByemail(
              widget.Etablissement, Auth().currentUser!.email.toString());
      setState(() {
        oneagent = result!; // Mettez à jour la liste
      });
      changeloading();
    } catch (e) {
      ScaffoldMessenger(
          child: SnackBar(
        content: Text("Erreur lors de la récupération des données merci : $e"),
        duration: Duration(seconds: 2),
        backgroundColor: Colors.red,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Text(
            "Agent",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          if (Auth().currentUser!.email.toString() ==
              widget.Etablissement["email"])
            Container(
              width: double.infinity,
              margin: EdgeInsets.all(5),
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                  border: Border.all(width: 1),
                  borderRadius: BorderRadius.circular(10)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                          "   Le total de vos ventes est ${widget.Etablissement["chiffre d'affaire"]}",
                          style: TextStyle(
                              color: const Color.fromARGB(255, 59, 31, 108),
                              fontWeight: FontWeight.w500)),
                      Text(
                          "   Votre etablissement a : ${widget.Etablissement["caisse etablissement"]}",
                          style: TextStyle(
                              color: const Color.fromARGB(255, 59, 31, 108),
                              fontWeight: FontWeight.w500)),
                      Text(
                        "   ${widget.Etablissement["proprietaire"]} vous avez :  ${widget.Etablissement["caisse admin"]}",
                        style: TextStyle(
                            color: const Color.fromARGB(255, 59, 31, 108),
                            fontWeight: FontWeight.w500),
                      ),
                      Text(
                        "   Votre abonnement :  ${widget.Etablissement["abonnement"]}",
                        style: TextStyle(
                            color: const Color.fromARGB(255, 59, 31, 108),
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  Optioncaisseetablissement(
                    etablissement: widget.Etablissement,
                    listagent: nomsDocuments,
                    onOptionSelected: () {
                      setState(() {
                        fetchetablissement();
                      });
                    },
                  ),
                ],
              ),
            ),
          if (agent!.voiragent == false)
            Container(
              margin: EdgeInsets.all(5),
              padding: EdgeInsets.all(0),
              decoration: BoxDecoration(
                  border: Border.all(width: 1),
                  borderRadius: BorderRadius.circular(10)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "   ${oneagent["nom"]}  ${oneagent["postnom"]}",
                    style: TextStyle(
                        color: const Color.fromARGB(255, 59, 31, 108),
                        fontWeight: FontWeight.w500),
                  ),
                  Optionagent(
                      agent: oneagent,
                      etablissement: widget.Etablissement,
                      acces: agent!,
                      listeagent: nomsDocuments,
                      onOptionSelected: () {
                        setState(() {
                          fetchangents();
                        });
                      })
                ],
              ),
            ),
          Expanded(
            child: _loading
                ? Center(
                    child: Container(
                      padding: EdgeInsets.only(top: 200),
                      child: Column(
                        children: [
                          CircularProgressIndicator.adaptive(),
                          Text("veuillez passienter...")
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    itemCount: agent!.voiragent ? nomsDocuments.length : 0,
                    itemBuilder: (context, index) {
                      return Container(
                        margin: EdgeInsets.all(5),
                        padding: EdgeInsets.all(0),
                        decoration: BoxDecoration(
                            border: Border.all(width: 1),
                            borderRadius: BorderRadius.circular(10)),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              "   ${nomsDocuments[index]["nom"]}  ${nomsDocuments[index]["postnom"]} \n   ${nomsDocuments[index]["email"]}",
                              style: TextStyle(
                                  color: const Color.fromARGB(255, 59, 31, 108),
                                  fontWeight: FontWeight.w500),
                            ),
                            Optionagent(
                                agent: nomsDocuments[index],
                                etablissement: widget.Etablissement,
                                acces: agent!,
                                listeagent: nomsDocuments,
                                onOptionSelected: () {
                                  setState(() {
                                    fetchangents();
                                  });
                                })
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
