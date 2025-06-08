import 'package:devmoi/controller/auth.dart';
import 'package:devmoi/view/Etablissement/VosEtablissements.dart';
import 'package:devmoi/view/Etablissement/ViewAgent/accesagent/loginAgent.dart';
import 'package:devmoi/view/Etablissement/creationetablissement.dart';
import 'package:flutter/material.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  final email = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text("accueil"),
        actions: [
          ElevatedButton.icon(
            onPressed: () async {
              await Auth().logOut();
            },
            label: Text("deconnexion"),
            icon: Icon(Icons.contacts_outlined),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Center(
          child: Column(
            children: [
              Icon(Icons.shopping_cart_rounded, size: 100, color: Colors.blue),
              Padding(
                padding: const EdgeInsets.all(5),
                child: Column(
                  children: [
                    ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                            return Creationpharmacie();
                          }));
                        },
                        label: Text("Creer votre etablissement ")),
                    SizedBox(
                      height: 50,
                    ),
                    ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                            return Vospharmacy(
                              key: UniqueKey(),
                            );
                          }));
                        },
                        label: Text("Aller a votre etablissement ")),
                    SizedBox(
                      height: 50,
                    ),
                    ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                            return LoginAgent();
                          }));
                        },
                        label: Text("Se connecter a un etablissement "))
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
