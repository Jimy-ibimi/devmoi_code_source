import 'package:devmoi/controller/compatibilite.dart';
import 'package:devmoi/controller/redirection.dart';
import 'package:flutter/material.dart';

class Updateversion extends StatefulWidget {
  const Updateversion({super.key});

  @override
  State<Updateversion> createState() => _UpdateversionState();
}

class _UpdateversionState extends State<Updateversion> {
  var versionCompatible;
  void changeloading() async {
    var Compatible = await Compatibilite().verifierVersion("1.0.0");
    setState(() {
      versionCompatible = Compatible;
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    changeloading();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: versionCompatible == false
          ? AppBar(
              title: const Text("Mise à jour de l'application"),
              backgroundColor: Colors.red,
            )
          : null,
      body: versionCompatible == null
          ? Center(
              child: Container(
                margin: const EdgeInsets.only(top: 300),
                child: Column(
                  children: [
                    Image.asset(
                      "asset/img/logo_app.png",
                      height: 130,
                    ),
                    CircularProgressIndicator(),
                  ],
                ),
              ),
            )
          : versionCompatible == true
              ? Redirection()
              : Center(
                  child: Column(
                    children: [
                      const Text(
                        "Une nouvelle version de l'application est disponible.",
                        style: TextStyle(
                          fontSize: 20,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Container(
                        margin: const EdgeInsets.all(20),
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: () {},
                          child: const Text("Mettre à jour l'application"),
                        ),
                      ),
                    ],
                  ),
                ),
    );
  }
}
