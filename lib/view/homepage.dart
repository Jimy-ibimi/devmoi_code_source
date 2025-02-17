import 'package:devmoi/controller/auth.dart';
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
              SizedBox(
                child: Column(
                  children: [
                    Text("les plus commander"),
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
