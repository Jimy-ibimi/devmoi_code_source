import 'package:devmoi/controller/compatibilite.dart';
import 'package:devmoi/controller/databaseAgent.dart';
import 'package:devmoi/controller/databaseEtablissement.dart';
import 'package:devmoi/modele/ModeleAgent.dart';
import 'package:devmoi/modele/modeleAdmin.dart';
import 'package:devmoi/modele/modeleconnexion.dart';
import 'package:devmoi/view/Etablissement/ViewAgent/agent.dart';
import 'package:devmoi/view/Etablissement/homeEtablissement.dart';
import 'package:flutter/material.dart';

class LoginAgent extends StatefulWidget {
  const LoginAgent({super.key});

  @override
  State<LoginAgent> createState() => _LoginAgentState();
}

class _LoginAgentState extends State<LoginAgent> {
  List<Map<String, dynamic>> nomsDocuments = [];
  List<Map<String, dynamic>> nomsetablissemnt = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    listEtablissement(); // Appelle la méthode ici
  }

  void changeloading() {
    setState(() {
      _loading = false;
    });
  }

  Future<void> listEtablissement() async {
    try {
      // Attendez les données de la base de données
      List<Map<String, dynamic>> result =
          await Databaseagent().recupereetblissementdansagent();
      for (var element in result) {
        Modeleconnexion connexion = Modeleconnexion(
          emailetablissement: element["email etablissement"] ?? "",
          motdepasse: element["mot de passe"] ?? "",
          nometablissement: element["nom etablissement"] ?? "",
          nomagent: "",
          postnomagent: "",
        );

        Map<String, dynamic>? etablissement =
            await DatabaseEtablissement().getEtablissementParId(connexion);
        setState(() {
          nomsetablissemnt.add(etablissement as Map<String, dynamic>);
        });
      }
      setState(() {
        nomsDocuments = result; // Mettez à jour la liste
      });
      changeloading();
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Erreur lors de la récupération des données"),
        duration: Duration(seconds: 2),
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Etablissement."),
      ),
      body: SafeArea(
        child: Column(
          children: [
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
                      itemCount: nomsDocuments.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: EdgeInsets.all(5),
                          decoration: BoxDecoration(
                              border: Border.all(width: 1),
                              borderRadius: BorderRadius.circular(10)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: TextButton(
                                    onPressed: () async {
                                      String version =
                                          "1.0.0"; // Remplacez par la version actuelle de votre application
                                      bool versionactuel = await Compatibilite()
                                          .verifierVersion(version);
                                      if (versionactuel) {
                                        Map<String, dynamic>? connectagent =
                                            await Databaseagent().loginagent(
                                                nomsDocuments[index]
                                                    ["email etablissement"],
                                                nomsDocuments[index]
                                                    ["nom etablissement"]);

                                        Modeleconnexion connexion =
                                            Modeleconnexion(
                                          emailetablissement:
                                              nomsDocuments[index]
                                                      ["email etablissement"] ??
                                                  "",
                                          motdepasse: nomsDocuments[index]
                                                  ["mot de passe"] ??
                                              "",
                                          nometablissement: nomsDocuments[index]
                                                  ["nom etablissement"] ??
                                              "",
                                          nomagent: "",
                                          postnomagent: "",
                                        );

                                        Map<String, dynamic>? etablissement =
                                            await DatabaseEtablissement()
                                                .getEtablissementParId(
                                                    connexion);
                                        bool verif =
                                            await DatabaseEtablissement()
                                                .verfierabonnementetablissement(
                                                    etablissement!);

                                        Modeleagent agent = Modeleagent(
                                          actif: connectagent?["actif"],
                                          creerarticle:
                                              connectagent?["creerlarticle"],
                                          ajoutarticle:
                                              connectagent?["ajoutstock"],
                                          modifierarticle:
                                              connectagent?["modifierarticle"],
                                          suprarticle:
                                              connectagent?["suprarticle"],
                                          suprventes:
                                              connectagent?["suprventes"],
                                          supragent: connectagent?["supragent"],
                                          modifagent:
                                              connectagent?["modifagent"],
                                          voiragent: connectagent?["voiragent"],
                                          nom: connectagent?["nom"],
                                          postnom: connectagent?["postnom"],
                                          vendre: connectagent?["vendre"],
                                          code: connectagent?["email"],
                                          decaisse: connectagent?["decaisse"],
                                          engager: connectagent?["engager"],
                                          confirmcode: "",
                                          idetablissement:
                                              connectagent?["idetablissement"],
                                          etablissement:
                                              connectagent?["etablissement"],
                                          voirlavente: true,
                                          voirlesventes:
                                              connectagent?["voir les ventes"],
                                        );

                                        if (verif) {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) {
                                                return HomeEtablissement(
                                                    etablissement:
                                                        etablissement!,
                                                    acces: agent,
                                                    fetchEtablissement:
                                                        Future.value());
                                              },
                                            ),
                                          );
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(SnackBar(
                                            content: Text(
                                                "Abonnement expiré ou non valide"),
                                            duration: Duration(seconds: 4),
                                            backgroundColor: Colors.red,
                                          ));
                                        }
                                      }
                                    },
                                    child: Text(
                                      nomsetablissemnt[index]["nom"],
                                      textAlign: TextAlign.start,
                                    )),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
