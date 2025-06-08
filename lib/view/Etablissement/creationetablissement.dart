import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:devmoi/controller/auth.dart';
import 'package:devmoi/controller/databaseEtablissement.dart';
import 'package:devmoi/modele/ModeleEtablissement.dart';
import 'package:flutter/material.dart';

class Creationpharmacie extends StatefulWidget {
  const Creationpharmacie({super.key});

  @override
  State<Creationpharmacie> createState() => _CreationpharmacieState();
}

class _CreationpharmacieState extends State<Creationpharmacie> {
  Modeleetablissement etablissement = Modeleetablissement(
      adresse: "", nom: "", rccm: "", proprietaire: "", telephone: "");
  final _formkey = GlobalKey<FormState>();
  bool _isloading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Creer votre etablissement"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Icon(
                  Icons.shopping_cart_rounded,
                  size: 100,
                  color: Colors.blue,
                ),
              ),
              Form(
                  key: _formkey,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 50, horizontal: 8.0),
                    child: Column(
                      children: [
                        TextFormField(
                          decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: "Entrer le nom de l'etablissement",
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "nom de l'etablissement obligatoire";
                            } else {
                              return null;
                            }
                          },
                          onChanged: (value) {
                            etablissement.nom = value.trim();
                          },
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: "Entrer le RCCM de l'etablissement",
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "RCCM de l'etablissement obligatoire";
                              } else {
                                return null;
                              }
                            },
                            onChanged: (value) {
                              etablissement.rccm = value.trim();
                            }),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: "Entrer l'adresse de l'etablissement",
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "adresse de l'etablissement obligatoire";
                              } else {
                                return null;
                              }
                            },
                            onChanged: (value) {
                              etablissement.adresse = value.trim();
                            }),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: "Entrer votre nom",
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "le nom est obligatoire";
                              } else {
                                return null;
                              }
                            },
                            onChanged: (value) {
                              etablissement.proprietaire = value.trim();
                            }),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                            keyboardType: TextInputType.phone,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: "Entrer votre numero de telephone",
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "le numero de telephone est obligatoire";
                              } else {
                                return null;
                              }
                            },
                            onChanged: (value) {
                              etablissement.telephone = value.trim();
                            }),
                        Container(
                            padding: EdgeInsets.all(10),
                            width: double.infinity,
                            child: ElevatedButton(
                                onPressed: _isloading
                                    ? null
                                    : () async {
                                        setState(() {
                                          _isloading = true;
                                        });
                                        if (_formkey.currentState!.validate()) {
                                          String nomPharmacie = etablissement
                                              .nom; // Récupérer le nom de l'établissement

                                          // Vérifier si le nom de la pharmacie existe déjà dans Firestore
                                          var existingPharmacie =
                                              await FirebaseFirestore.instance
                                                  .collection(Auth()
                                                      .currentUser!
                                                      .email
                                                      .toString())
                                                  .get();

                                          // Vérifier si le nom existe sans tenir compte de la casse
                                          bool exists = existingPharmacie.docs
                                              .any((doc) =>
                                                  doc['nom']
                                                      .toString()
                                                      .toLowerCase() ==
                                                  nomPharmacie.toLowerCase());

                                          if (!exists) {
                                            // Si le nom n'existe pas, créer la pharmacie
                                            DatabaseEtablissement()
                                                .createEtablissement(
                                                    etablissement);
                                            setState(() {
                                              _isloading = false;
                                              // Réinitialiser le formulaire
                                            });
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                    "Vous avez cree un établissement."),
                                              ),
                                            );
                                            Navigator.of(context).pop();
                                          } else {
                                            // Afficher un message que la pharmacie existe déjà
                                            ScaffoldMessenger.of(context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(
                                                    "Vous avez déjà un établissement avec ce nom."),
                                              ),
                                            );
                                          }
                                        }
                                        setState(() {
                                          _isloading = false;
                                        });
                                      },
                                child: _isloading
                                    ? CircularProgressIndicator()
                                    : Text(
                                        "Creer",
                                        style: TextStyle(fontSize: 20),
                                      )))
                      ],
                    ),
                  ))
            ],
          ),
        ),
      ),
    );
  }
}
