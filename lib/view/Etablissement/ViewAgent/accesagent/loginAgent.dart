import 'dart:ffi';

import 'package:devmoi/controller/databaseAgent.dart';
import 'package:devmoi/controller/databaseEtablissement.dart';
import 'package:devmoi/modele/ModeleAgent.dart';
import 'package:devmoi/modele/modeleconnexion.dart';
import 'package:devmoi/view/Etablissement/homeEtablissement.dart';
import 'package:flutter/material.dart';

class LoginAgent extends StatefulWidget {
  const LoginAgent({super.key});

  @override
  State<LoginAgent> createState() => _LoginAgentState();
}

class _LoginAgentState extends State<LoginAgent> {
  bool isloading = false;
  Modeleconnexion connexion = Modeleconnexion(
      emailetablissement: "",
      motdepasse: "",
      nometablissement: "",
      nomagent: "",
      postnomagent: "");

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Se connecter à un etablissement."),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Icon(Icons.shopping_cart_rounded, size: 100, color: Colors.blue),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Nom',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Veuillez entrer votre nom';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        connexion.nomagent = value.trim();
                        print("voici le nom : ${connexion.nomagent}");
                      },
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Nom de l\'etablissement',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Veuillez entrer le nom de l\'etablissement';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        connexion.nometablissement = value.trim();
                      },
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: "Email de l'etablissement",
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return "Veuillez entrer l'email de l'etablissement";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        connexion.emailetablissement = value.trim();
                      },
                    ),
                    SizedBox(height: 20),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Mot de passe',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Veuillez entrer votre mot de passe';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        connexion.motdepasse = value.trim();
                      },
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: isloading
                      ? null
                      : () async {
                          if (_formKey.currentState!.validate()) {
                            setState(() {
                              isloading = true;
                            });
                            try {
                              Map<String, dynamic>? connectagent =
                                  await Databaseagent().loginagent(connexion);
                              Map<String, dynamic>? etablissement =
                                  await DatabaseEtablissement()
                                      .getEtablissementParNom(connexion);

                              if (connectagent != null &&
                                  etablissement != null) {
                                if (connectagent["mot de passe"] ==
                                    connexion.motdepasse) {
                                  Modeleagent agent = Modeleagent(
                                    actif: connectagent["actif"],
                                    creerarticle: connectagent["creerlarticle"],
                                    ajoutarticle: connectagent["ajoutstock"],
                                    modifierarticle:
                                        connectagent["modifierarticle"],
                                    suprarticle: connectagent["suprarticle"],
                                    suprventes: connectagent["suprventes"],
                                    supragent: connectagent["supragent"],
                                    modifagent: connectagent["modifagent"],
                                    voiragent: connectagent["voiragent"],
                                    nom: connectagent["nom"],
                                    postnom: connectagent["postnom"],
                                    vendre: connectagent["vendre"],
                                    code: connectagent["mot de passe"],
                                    decaisse: connectagent["decaisse"],
                                    engager: connectagent["engager"],
                                    confirmcode: connectagent["confirmcode"],
                                    idetablissement:
                                        connectagent["idetablissement"],
                                    etablissement:
                                        connectagent["etablissement"],
                                    voirlavente: true,
                                    voirlesventes:
                                        connectagent["voir les ventes"],
                                  );

                                  Navigator.push(context,
                                      MaterialPageRoute(builder: (context) {
                                    return HomeEtablissement(
                                      fetchEtablissement: Future.value(),
                                      etablissement: etablissement,
                                      acces: agent,
                                      key: UniqueKey(),
                                    );
                                  }));
                                  _formKey.currentState!.reset();
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      backgroundColor: Colors.red,
                                      duration: Duration(seconds: 3),
                                      content: Text("incoherence de données"),
                                    ),
                                  );
                                }
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    backgroundColor: Colors.red,
                                    duration: Duration(seconds: 3),
                                    content: Text("incoherence de données"),
                                  ),
                                );
                              }
                            } catch (e) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Colors.red,
                                  duration: Duration(seconds: 3),
                                  content: Text("Erreur lors de la connexion"),
                                ),
                              );
                            }
                            setState(() {
                              isloading = false;
                            });
                          }
                        },
                  child: isloading
                      ? CircularProgressIndicator()
                      : Text("Se connecter"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
