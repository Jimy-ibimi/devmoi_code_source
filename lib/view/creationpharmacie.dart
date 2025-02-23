import 'package:devmoi/controller/auth.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Creationpharmacie extends StatefulWidget {
  const Creationpharmacie({super.key});

  @override
  State<Creationpharmacie> createState() => _CreationpharmacieState();
}

class _CreationpharmacieState extends State<Creationpharmacie> {
  final _pharmacie = TextEditingController();
  final _formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("Creer votre pharmacie"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Image.asset(
                  "asset/img/medical_11540257.png",
                  height: 200,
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
                            controller: _pharmacie,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              labelText: 'Entrer le nom du pharmacie',
                            ),
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return "nom du pharmacie obligatoire";
                              } else {
                                return null;
                              }
                            }),
                        Container(
                            padding: EdgeInsets.all(10),
                            width: double.infinity,
                            child: ElevatedButton(
                                onPressed: () async {
                                  if (_formkey.currentState!.validate()) {
                                    final nom = _pharmacie.text;
                                    final _collectionReference =
                                        FirebaseFirestore.instance
                                            .collection("pharmacie")
                                            .doc(Auth().currentUser!.uid);
                                    final verify =
                                        await _collectionReference.get();
                                    if (verify.exists == false) {
                                      _collectionReference
                                          .set({"nom_pharmcie": nom});
                                    }
                                  }
                                },
                                child: Text(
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
