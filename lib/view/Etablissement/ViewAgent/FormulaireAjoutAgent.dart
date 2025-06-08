import 'package:devmoi/controller/databaseAgent.dart';
import 'package:devmoi/modele/ModeleAgent.dart';
import 'package:flutter/material.dart';

class Formulaireajoutagent extends StatefulWidget {
  Map<String, dynamic> etablissement;
  final VoidCallback onOptionSelected;

  Formulaireajoutagent(
      {super.key, required this.etablissement, required this.onOptionSelected});

  @override
  State<Formulaireajoutagent> createState() => _FormulaireajoutagentState();
}

class _FormulaireajoutagentState extends State<Formulaireajoutagent> {
  bool isLoading = false;
  final Modeleagent agent = Modeleagent(
      nom: "",
      postnom: "",
      code: "",
      confirmcode: "",
      actif: true,
      ajoutarticle: false,
      creerarticle: false,
      decaisse: false,
      engager: false,
      vendre: false,
      idetablissement: "",
      etablissement: "",
      modifierarticle: false,
      suprarticle: false,
      suprventes: false,
      supragent: false,
      modifagent: false,
      voiragent: false,
      voirlavente: false,
      voirlesventes: false);
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Ajouter un agent."),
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
                      decoration: InputDecoration(
                        labelText: 'Nom',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value!.trim() == null || value.trim().isEmpty) {
                          return 'Veuillez entrer le nom du médicament';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        agent.nom = value.trim();
                      },
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    TextFormField(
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
                        agent.postnom = value.trim();
                      },
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    TextFormField(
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
                        agent.code = value.trim();
                      },
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    TextFormField(
                      decoration: InputDecoration(
                        labelText: 'Confirmer le code.',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value!.trim() == null || value.trim().isEmpty) {
                          return 'Veuillez confirmer le code.';
                        } else if (value.trim() != agent.code) {
                          return "Le mot de passe ne corespond pas.";
                        }
                        return null;
                      },
                      onChanged: (value) {
                        agent.confirmcode = value.trim();
                      },
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 20),
                      width: double.infinity,
                      child: ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () async {
                                  if (_formKey.currentState!.validate()) {
                                    setState(() {
                                      isLoading = true;
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(
                                            content: Text("Connexion....")));
                                    agent.etablissement =
                                        widget.etablissement["nom"];
                                    var existe = await Databaseagent()
                                        .findFirstAgentByName(
                                            widget.etablissement, agent.nom);
                                    if (existe != null ||
                                        agent.nom.toLowerCase().trim() ==
                                            widget.etablissement["proprietaire"]
                                                .toString()
                                                .toLowerCase()
                                                .trim()) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(
                                              "Un agent avec ce nom existe deja."),
                                        ),
                                      );
                                      setState(() {
                                        isLoading = false;
                                      });
                                    } else {
                                      await Databaseagent().CreateAgent(
                                          widget.etablissement, agent);
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content:
                                              Text("Agent ajouté avec succès."),
                                        ),
                                      );
                                      widget.onOptionSelected();
                                      Navigator.pop(context, true);
                                    }
                                  }
                                },
                          child: isLoading
                              ? CircularProgressIndicator()
                              : const Text("Ajouter")),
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
