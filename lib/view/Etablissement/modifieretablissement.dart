import 'package:devmoi/controller/databaseEtablissement.dart';
import 'package:devmoi/modele/ModeleEtablissement.dart';
import 'package:flutter/material.dart';

class Modifieretablissement extends StatefulWidget {
  Map<String, dynamic> modifie;
  final Future<void> fetchetablissement;
  Modifieretablissement(
      {super.key, required this.modifie, required this.fetchetablissement});

  @override
  State<Modifieretablissement> createState() => _ModifieretablissementState();
}

class _ModifieretablissementState extends State<Modifieretablissement> {
  final _formkey = GlobalKey<FormState>();
  bool loading = false;
  Modeleetablissement? etablissement;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    etablissement = Modeleetablissement(
      adresse: widget.modifie["adresse"],
      nom: widget.modifie["nom"],
      rccm: widget.modifie["rccm"],
      proprietaire: widget.modifie["proprietaire"],
      telephone: widget.modifie["telephone"] ?? "00000000",
    );
    widget.fetchetablissement;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Modifier l'etablissement ${etablissement!.nom} ."),
          backgroundColor: Colors.blue,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Form(
                  key: _formkey,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 20, horizontal: 8.0),
                    child: Column(
                      children: [
                        TextFormField(
                          initialValue: etablissement?.nom,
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
                            etablissement?.nom = value.trim();
                          },
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                            initialValue: etablissement?.rccm,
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
                              etablissement?.rccm = value.trim();
                            }),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                            initialValue: etablissement?.adresse,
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
                              etablissement?.adresse = value.trim();
                            }),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                            initialValue: etablissement?.proprietaire,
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
                              etablissement?.proprietaire = value.trim();
                            }),
                        SizedBox(
                          height: 20,
                        ),
                        TextFormField(
                            keyboardType: TextInputType.phone,
                            initialValue: etablissement?.telephone,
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
                              etablissement?.telephone = value.trim();
                            }),
                        Container(
                            padding: EdgeInsets.all(10),
                            width: double.infinity,
                            child: ElevatedButton(
                                onPressed: loading
                                    ? null
                                    : () async {
                                        setState(() {
                                          loading = true;
                                        });
                                        if (_formkey.currentState!.validate()) {
                                          await DatabaseEtablissement()
                                              .UpdateEtablissement(
                                                  widget.modifie["nom"],
                                                  etablissement!);
                                          widget.fetchetablissement;
                                          // ignore: use_build_context_synchronously
                                          Navigator.of(context).pop();
                                        }
                                        setState(() {
                                          loading = false;
                                        });
                                      },
                                child: loading
                                    ? CircularProgressIndicator()
                                    : Text(
                                        "Modifier",
                                        style: TextStyle(fontSize: 20),
                                      )))
                      ],
                    ),
                  ))
            ],
          ),
        ));
  }
}
