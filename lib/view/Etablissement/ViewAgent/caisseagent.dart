import 'package:devmoi/controller/databaseAgent.dart';
import 'package:devmoi/modele/ModeleAgent.dart';
import 'package:flutter/material.dart';

class Caisseagent extends StatefulWidget {
  Map<String, dynamic> modifie;
  Modeleagent acces;
  Map<String, dynamic> etablissement;
  final VoidCallback onOptionSelected;

  Caisseagent(
      {super.key,
      required this.modifie,
      required this.acces,
      required this.etablissement,
      required this.onOptionSelected});

  @override
  State<Caisseagent> createState() => _CaisseagentState();
}

class _CaisseagentState extends State<Caisseagent> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Caisse"),
        centerTitle: true,
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(" le solde de la caisse est de : ${widget.modifie["caisse"]}",
                style: TextStyle(fontSize: 15)),
            const SizedBox(height: 20),
            Container(
              width: double.infinity,
              margin: EdgeInsets.symmetric(horizontal: 20),
              child: ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () async {
                        setState(() {
                          isLoading = true;
                        });
                        try {
                          await Databaseagent().decaisseagent(
                              widget.etablissement,
                              widget.acces,
                              widget.modifie);
                          widget.onOptionSelected();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Caisse mise à jour avec succès"),
                              duration: Duration(seconds: 2),
                            ),
                          );
                          Navigator.of(context).pop();
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("caisse vide ou erreur"),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                        setState(() {
                          isLoading = false;
                        });
                      },
                child: isLoading
                    ? CircularProgressIndicator()
                    : Text("transferer l'argent"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
