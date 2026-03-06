import 'package:devmoi/controller/compatibilite.dart';
import 'package:devmoi/controller/databaseEtablissement.dart';
import 'package:devmoi/modele/modeleAdmin.dart';
import 'package:devmoi/view/Etablissement/homeEtablissement.dart';
import 'package:devmoi/view/Etablissement/modifieretablissement.dart';
import 'package:devmoi/view/Etablissement/optionabonnement.dart';
import 'package:flutter/material.dart';

class Vospharmacy extends StatefulWidget {
  const Vospharmacy({super.key});

  @override
  State<Vospharmacy> createState() => _VospharmacyState();
}

class _VospharmacyState extends State<Vospharmacy> {
  List<Map<String, dynamic>> nomsDocuments = [];
  bool _loading = true;
  final GlobalKey<HomeEtablissementState> homeKey =
      GlobalKey<HomeEtablissementState>();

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
          await DatabaseEtablissement().fetchEtablissement();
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
                                      bool isValid =
                                          await DatabaseEtablissement()
                                              .verfierabonnementetablissement(
                                                  nomsDocuments[index]);

                                      if (versionactuel) {
                                        if (isValid) {
                                          Navigator.push(context,
                                              MaterialPageRoute(
                                                  builder: (context) {
                                            return HomeEtablissement(
                                              fetchEtablissement:
                                                  listEtablissement(),
                                              etablissement:
                                                  nomsDocuments[index],
                                              key: UniqueKey(),
                                              acces: Modeleadmin(
                                                nom: nomsDocuments[index]
                                                    ["proprietaire"],
                                              ),
                                            );
                                          }));
                                        } else {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => PaymentPage(
                                                  montant: nomsDocuments[index]
                                                      ["abonnement"]),
                                            ),
                                          );
                                        }
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(SnackBar(
                                          content: Text(
                                              "Veuillez mettre à jour l'application pour continuer."),
                                          duration: Duration(seconds: 2),
                                        ));
                                      }
                                    },
                                    child: Text(
                                      nomsDocuments[index]["nom"],
                                      textAlign: TextAlign.start,
                                    )),
                              ),
                              IconButton(
                                  onPressed: () async {
                                    Navigator.push(context,
                                        MaterialPageRoute(builder: (context) {
                                      return Modifieretablissement(
                                        key: UniqueKey(),
                                        modifie: nomsDocuments[index],
                                        fetchetablissement: listEtablissement(),
                                      );
                                    })).then((_) {
                                      // Appel de la méthode pour mettre à jour la liste après la modification
                                      listEtablissement();
                                    });
                                  },
                                  icon: Icon(Icons.edit)),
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
