import 'package:devmoi/controller/databaseAgent.dart';
import 'package:devmoi/controller/databaseuser.dart';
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
                        labelText: 'email de l\'agent',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value!.trim() == null || value.trim().isEmpty) {
                          return 'Veuillez entrer un email';
                        } else if (agent.code == agent.confirmcode) {
                          return "l'email de l'agent doit etre correcte";
                        }
                        return null;
                      },
                      onChanged: (value) async {
                        Map<String, dynamic>? user =
                            await Databaseuser().getEmailAgent(value.trim());
                        agent.code = user?["email"] ?? "";
                        print("Email de l'agent: ${agent.code}");
                      },
                    ),
                    SizedBox(
                      height: 10,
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

                                    agent.etablissement =
                                        widget.etablissement["nom"];
                                    var existe = await Databaseagent()
                                        .findFirstAgentByemail(
                                            widget.etablissement, agent.code);
                                    print("existe : $existe");
                                    if (existe != null ||
                                        agent.code ==
                                            widget.etablissement["email"]
                                                .toString()
                                                .toLowerCase()
                                                .trim()) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content:
                                              Text("Cet agent existe deja."),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      setState(() {
                                        isLoading = false;
                                      });
                                    } else {
                                      // Appel de la méthode pour ajouter l'agent

                                      await Databaseagent().CreateAgent(
                                          widget.etablissement, agent);
                                      await Databaseuser().ajoutetablissement(
                                          agent.code,
                                          widget.etablissement["nom"],
                                          widget.etablissement["email"]);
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
