import 'package:devmoi/controller/PanierProvider.dart';
import 'package:devmoi/view/Etablissement/Article/BoiteDeDialogClient.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

@immutable
class Optionpanier extends StatelessWidget {
  final Map<String, dynamic> etablissement;
  final String vendeur;
  const Optionpanier(
      {super.key, required this.etablissement, required this.vendeur});

  @override
  Widget build(BuildContext context) {
    final produits = Provider.of<Panierprovider>(context);
    return PopupMenuButton<String>(
      icon: Icon(
          Icons.shopping_cart_outlined), // Icône avec trois points verticaux
      onSelected: (String value) async {
        // Action à réaliser lorsque l'option est sélectionnée
        switch (value) {
          case "facture":
            if (produits.produitsLength > 0) {
              await nomduclient(context, etablissement, vendeur);
            } else {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text("Aucun produit dans le panier"),
                duration: Duration(seconds: 2),
              ));
            }
            break;
          case "vider panier":
            if (produits.produitsLength > 0) {
              produits.viderPanier();
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text("Panier vidé"),
                duration: Duration(seconds: 2),
              ));
            } else {
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                content: Text("Aucun produit dans le panier"),
                duration: Duration(seconds: 2),
              ));
            }
            break;
        }
      },
      itemBuilder: (BuildContext context) {
        return [
          PopupMenuItem<String>(
            value: "facture",
            child: Row(
              children: [
                Icon(Icons.fact_check),
                Text(" facture"),
              ],
            ),
          ),
          PopupMenuItem<String>(
            value: "vider panier",
            child: Row(
              children: [
                Icon(Icons.cancel),
                Text("Vider le panier"),
              ],
            ),
          ),
        ];
      },
    );
  }
}
