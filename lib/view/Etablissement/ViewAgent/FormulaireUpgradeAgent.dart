import 'dart:math';

import 'package:devmoi/controller/databaseAgent.dart';
import 'package:devmoi/modele/ModeleAgent.dart';
import 'package:flutter/material.dart';

class FormulaireaUpdateAgent extends StatefulWidget {
  final Map<String, dynamic> etablissement;
  final Map<String, dynamic> modifie;
  final Modeleagent acces;
  final List lstagent;
  final VoidCallback onOptionSelected;

  FormulaireaUpdateAgent(
      {super.key,
      required this.etablissement,
      required this.modifie,
      required this.acces,
      required this.lstagent,
      required this.onOptionSelected});

  @override
  State<FormulaireaUpdateAgent> createState() => _FormulaireaUpdateAgentState();
}

class _FormulaireaUpdateAgentState extends State<FormulaireaUpdateAgent> {
  final _formKey = GlobalKey<FormState>();
  Modeleagent? agent;
  String anciennom = "";
  String proprietaire = "";
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    anciennom = widget.modifie["nom"];
    proprietaire =
        widget.etablissement["proprietaire"].toString().toLowerCase().trim();
    print(proprietaire);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Modifier un agent."),
      ),
      body: SingleChildScrollView(
        child: ListBody(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.all(8),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      initialValue: widget.modifie["nom"],
                      decoration: InputDecoration(
                        labelText: 'Nom',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value!.trim() == null || value.trim().isEmpty) {
                          return 'Veuillez entrer le nom de l\'agent';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        widget.modifie["nom"] = value.trim().toLowerCase();
                      },
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    TextFormField(
                      initialValue: widget.modifie["postnom"],
                      decoration: InputDecoration(
                        labelText: 'Post-nom',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value!.trim() == null || value.trim().isEmpty) {
                          return 'Veuillez entrer le post-nom du médicament';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        widget.modifie["postnom"] = value.trim();
                      },
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    TextFormField(
                      initialValue: widget.modifie["mot de passe"],
                      decoration: InputDecoration(
                        labelText: 'code',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value!.trim() == null || value.trim().isEmpty) {
                          return 'Veuillez entrer un code';
                        } else if (value.trim().length < 6) {
                          return "Le mot de passe doit avoir plus de 5 caracteres";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        widget.modifie["mot de passe"] = value.trim();
                      },
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    TextFormField(
                      initialValue: widget.modifie["confirmcode"],
                      decoration: InputDecoration(
                        labelText: 'Confirmer le code.',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value!.trim() == null || value.trim().isEmpty) {
                          return 'Veuillez confirmer le code.';
                        } else if (value.trim() !=
                            widget.modifie["mot de passe"]) {
                          return "Le mot de passe ne corespond pas.";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        widget.modifie["confirmcode"] = value.trim();
                      },
                    ),
                    Divider(),
                    CheckboxListTile(
                      title: Text('votre agent peut ajouter de stock ?'),
                      value: widget.modifie["ajoutstock"],
                      onChanged: (value) {
                        setState(() {
                          widget.modifie["ajoutstock"] = value!;
                        });
                      },
                    ),
                    Divider(),
                    CheckboxListTile(
                      title: Text('votre agent peut cree un article ?'),
                      value: widget.modifie["creerlarticle"],
                      onChanged: (value) {
                        setState(() {
                          widget.modifie["creerlarticle"] = value!;
                        });
                      },
                    ),
                    Divider(),
                    CheckboxListTile(
                      title: Text("votre agent peut retirer de l'argent ?"),
                      value: widget.modifie["decaisse"] ?? false,
                      onChanged: (value) {
                        setState(() {
                          widget.modifie["decaisse"] = value ?? false;
                        });
                      },
                    ),
                    Divider(),
                    CheckboxListTile(
                      title: Text('votre agent peut ajouter un autre agent ?'),
                      value: widget.modifie["engager"],
                      onChanged: (value) {
                        setState(() {
                          widget.modifie["engager"] = value!;
                        });
                      },
                    ),
                    Divider(),
                    CheckboxListTile(
                      title: Text('votre agent peut modifier un article ?'),
                      value: widget.modifie["modifierarticle"],
                      onChanged: (value) {
                        setState(() {
                          widget.modifie["modifierarticle"] = value!;
                        });
                      },
                    ),
                    Divider(),
                    CheckboxListTile(
                      title: Text('votre agent peut supprimer un article ?'),
                      value: widget.modifie["suprarticle"],
                      onChanged: (value) {
                        setState(() {
                          widget.modifie["suprarticle"] = value!;
                        });
                      },
                    ),
                    Divider(),
                    CheckboxListTile(
                      title: Text('votre agent peut vendre ?'),
                      value: widget.modifie["vendre"],
                      onChanged: (value) {
                        setState(() {
                          widget.modifie["vendre"] = value!;
                        });
                      },
                    ),
                    Divider(),
                    CheckboxListTile(
                      title: Text('votre agent peut voir les ventes ?'),
                      value: widget.modifie["voir les ventes"],
                      onChanged: (value) {
                        setState(() {
                          widget.modifie["voir les ventes"] = value!;
                        });
                      },
                    ),
                    Divider(),
                    CheckboxListTile(
                      title: Text('votre agent peut voir les agents ?'),
                      value: widget.modifie["voiragent"],
                      onChanged: (value) {
                        setState(() {
                          widget.modifie["voiragent"] = value!;
                        });
                      },
                    ),
                    Divider(),
                    CheckboxListTile(
                      title: Text('votre agent peut supprimer un agent ?'),
                      value: widget.modifie["supragent"],
                      onChanged: (value) {
                        setState(() {
                          widget.modifie["supragent"] = value!;
                        });
                      },
                    ),
                    Divider(),
                    CheckboxListTile(
                      title: Text('votre agent peut modifier un agent ?'),
                      value: widget.modifie["modifagent"],
                      onChanged: (value) {
                        setState(() {
                          widget.modifie["modifagent"] = value!;
                        });
                      },
                    ),
                    Divider(),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () async {
                                  final Map<String, dynamic> connectagent =
                                      widget.modifie;
                                  // Initialisation de l'agent avec les valeurs de modifie
                                  agent = Modeleagent(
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
                                        widget.modifie["voir les ventes"],
                                  );
                                  if (_formKey.currentState!.validate()) {
                                    setState(() {
                                      isLoading = true;
                                    });
                                    var existe = false;
                                    for (var element in widget.lstagent) {
                                      if (element["nom"]
                                              .toString()
                                              .toLowerCase() ==
                                          widget.modifie["nom"]
                                              .toString()
                                              .toLowerCase()) {
                                        existe = true;
                                      } else if (widget.modifie["nom"]
                                              .toString()
                                              .toLowerCase()
                                              .trim() ==
                                          proprietaire) {
                                        existe = true;
                                      }
                                    }

                                    if (existe == false ||
                                        widget.modifie["nom"]
                                                .toString()
                                                .toLowerCase() ==
                                            anciennom.toLowerCase()) {
                                      await Databaseagent().UpgradeAgent(
                                          widget.etablissement,
                                          agent!,
                                          anciennom);
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                              "Agent modifié avec succès."),
                                        ),
                                      );
                                      Navigator.pop(context, true);
                                    } else {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                              "Un agent avec ce nom existe déjà."),
                                        ),
                                      );
                                    }
                                  }
                                },
                          child: isLoading
                              ? CircularProgressIndicator()
                              : const Text("Modifier")),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
