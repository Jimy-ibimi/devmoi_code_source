import 'package:devmoi/controller/auth.dart';
import 'package:devmoi/view/Vospharmacy.dart';
import 'package:devmoi/view/creationpharmacie.dart';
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
              Text(Auth().currentUser!.email!.toString()),
              Text(Auth().currentUser!.uid),
              Padding(
                padding: const EdgeInsets.only(top: 150),
                child: Column(
                  children: [
                    ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                            return Creationpharmacie();
                          }));
                        },
                        label: Text("creer votre pharmacie")),
                    SizedBox(
                      height: 50,
                    ),
                    ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(context,
                              MaterialPageRoute(builder: (context) {
                            return Vospharmacy();
                          }));
                        },
                        label: Text("aller a votre pharmacie")),
                    SizedBox(
                      height: 50,
                    ),
                    ElevatedButton.icon(
                        onPressed: () {},
                        label: Text("se connecter a une pharmacie"))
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
