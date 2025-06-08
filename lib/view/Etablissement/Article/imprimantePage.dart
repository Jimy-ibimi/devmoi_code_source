import 'package:blue_thermal_printer/blue_thermal_printer.dart';
import 'package:devmoi/controller/PanierProvider.dart';
import 'package:devmoi/controller/databaseVente.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

class ImprimantePage extends StatefulWidget {
  final List<Map<String, dynamic>> produits;
  final Map<String, dynamic> etablissement; // Informations sur l'établissement
  final String vendeur;
  final String client;

  const ImprimantePage({
    super.key,
    required this.produits,
    required this.etablissement,
    required this.vendeur,
    required this.client,
  });

  @override
  State<ImprimantePage> createState() => _ImprimantePageState();
}

class _ImprimantePageState extends State<ImprimantePage> {
  BlueThermalPrinter bluetooth = BlueThermalPrinter.instance;
  List<BluetoothDevice> devices = [];
  BluetoothDevice? selectedDevice;
  bool isLoading = false; // Variable pour gérer le chargement

  @override
  void initState() {
    super.initState();
    _getDevices();
  }

  Future<void> _getDevices() async {
    List<BluetoothDevice> devices = await bluetooth.getBondedDevices();
    setState(() {
      this.devices = devices;
    });
  }

  Future<bool> printInvoice() async {
    if (selectedDevice != null) {
      try {
        // Établir la connexion à l'imprimante
        await bluetooth.connect(selectedDevice!);
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text("Connexion...")));
        // Vérifier si la connexion a réussi
        if (await bluetooth.isConnected == true) {
          String invoiceContent = _generateInvoiceContent();
          await bluetooth.printCustom(invoiceContent, 1, 1);
          return true; // Connexion et impression réussies
        } else {
          // ignore: use_build_context_synchronously
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("Échec de la connexion à l'imprimante"),
          ));
          return false; // Échec de la connexion
        }
      } catch (e) {
        // Gérer les erreurs de connexion ou d'impression
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text("Allumer l'imprimante"),
        ));
        return false; // Erreur lors de la connexion
      } finally {
        // Toujours déconnecter après l'impression
        await bluetooth.disconnect();
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("Veuillez sélectionner une imprimante"),
      ));
      return false; // Aucune imprimante sélectionnée
    }
  }

  String _generateInvoiceContent() {
    StringBuffer buffer = StringBuffer();

    // Informations sur l'établissement
    buffer.writeln("Etablissement: ${widget.etablissement["nom"]}");
    buffer.writeln("Date: ${DateFormat('dd/MM/yyyy').format(DateTime.now())}");
    buffer.writeln("RCCM: ${widget.etablissement["rccm"]}");
    buffer.writeln("Email: ${widget.etablissement["email"]}");
    buffer.writeln("Telephone: ${widget.etablissement["telephone"]}");
    buffer.writeln("Adresse: ${widget.etablissement["adresse"]}");
    buffer.writeln("Client : ${widget.client}");
    buffer.writeln("Vendeur: ${widget.vendeur}");
    buffer.writeln("\n");

    // Détails des produits
    buffer.writeln("Produits :");
    for (var produit in widget.produits) {
      buffer.writeln(
          "${produit["nom"]}:${produit["prix"]}x${produit["quantite"]}=${produit["prix"] * produit["quantite"]}");
    }

    double total = widget.produits.fold(
        0, (sum, produit) => sum + (produit["prix"] * produit["quantite"]));
    buffer.writeln("--------------------------------");
    buffer.writeln("Total: $total");
    buffer.writeln("--------------------------------");

    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    final panier = Provider.of<Panierprovider>(context);
    return Scaffold(
      appBar: AppBar(
        title: Text("Choisir l'imprimante"),
        backgroundColor: Colors.blue,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: devices.length,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.all(8.0),
                  padding: EdgeInsets.all(8.0),
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.blue),
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: isLoading
                      ? Center(
                          child: CircularProgressIndicator(),
                        )
                      : TextButton(
                          onPressed: () async {
                            setState(() {
                              selectedDevice = devices[index];
                              isLoading = true; // Démarrer le chargement
                            });
                            bool connexion = await printInvoice();
                            if (connexion) {
                              await Databasevente()
                                  .ajoutervente(
                                widget.etablissement,
                                widget.vendeur,
                                widget.client,
                                widget.produits,
                                widget.produits.fold<double>(
                                    0,
                                    (sum, produit) =>
                                        sum +
                                        (produit["prix"] *
                                            produit["quantite"])),
                              )
                                  .then((_) {
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(SnackBar(
                                  content: Text("Impression réussie"),
                                ));
                                // Vider le panier après l'impression
                                panier.viderPanier();
                                Navigator.pop(context);
                                Navigator.pop(context);
                              }).catchError((error) {
                                print(
                                    "Erreur lors de l'ajout de la vente: $error");
                                ScaffoldMessenger.of(context)
                                    .showSnackBar(SnackBar(
                                  content: Text("Erreur de reseau"),
                                ));
                              });
                            } else {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(SnackBar(
                                content: Text("Erreur lors de l'impression"),
                              ));
                            }
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.print),
                              Text(devices[index].name ?? "Unknown"),
                            ],
                          ),
                        ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
