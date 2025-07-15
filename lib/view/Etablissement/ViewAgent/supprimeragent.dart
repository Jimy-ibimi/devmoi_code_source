import 'package:devmoi/controller/databaseAgent.dart';
import 'package:flutter/material.dart';

class Supprimeragent extends StatefulWidget {
  Map<String, dynamic> nompharmacie;
  Map<String, dynamic> modifie;
  final VoidCallback onOptionSelected;

  Supprimeragent(
      {super.key,
      required this.nompharmacie,
      required this.modifie,
      required this.onOptionSelected});

  @override
  State<Supprimeragent> createState() => _SupprimeragentState();
}

class _SupprimeragentState extends State<Supprimeragent> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Supprimer un agent"),
        backgroundColor: Colors.red,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8),
              child: Text("Voulez vous supprimer ${widget.modifie["nom"]} ?"),
            ),
            Container(
              margin: const EdgeInsets.all(10),
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading
                    ? null
                    : () async {
                        setState(() {
                          isLoading = true;
                        });
                        await Databaseagent().deleteagent(
                            widget.nompharmacie, widget.modifie["email"]);
                        widget.onOptionSelected();
                        Navigator.of(context).pop();
                      },
                child:
                    isLoading ? CircularProgressIndicator() : const Text("Oui"),
              ),
            )
          ],
        ),
      ),
    );
  }
}
