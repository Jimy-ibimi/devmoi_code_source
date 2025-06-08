import 'package:devmoi/controller/databaseVente.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class Ventejournalier extends StatefulWidget {
  final Map<String, dynamic> etablissement;
  const Ventejournalier({super.key, required this.etablissement});

  @override
  State<Ventejournalier> createState() => _VentejournalierState();
}

class _VentejournalierState extends State<Ventejournalier> {
  bool loading = true;
  List<Map<String, dynamic>> ventes = [];
  @override
  void initState() {
    super.initState();
    fetchvente();
  }

  void changeloading() {
    setState(() {
      loading = false;
    });
  }

  Future<void> fetchvente() async {
    try {
      // Attendez les données de la base de données
      List<Map<String, dynamic>> result =
          await Databasevente().recupererVenteJournalier(widget.etablissement);
      setState(() {
        ventes = result; // Mettez à jour la liste
        // Trier la liste par date de vente, de la plus récente à la plus ancienne
        ventes.sort((a, b) => b['date de vente'].compareTo(a['date de vente']));
      });
      changeloading();
    } catch (e) {
      print('Erreur lors de la récupération des données : $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Vente journalier"),
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Column(
            children: [
              Flexible(
                child: loading
                    ? Center(child: CircularProgressIndicator())
                    : ListView.builder(
                        itemCount: ventes.length,
                        itemBuilder: (context, index) {
                          // Convertir le timestamp en DateTime
                          DateTime dateVente =
                              ventes[index]["date de vente"].toDate();
                          // Formater la date au format souhaité
                          String dateVenteStr =
                              "${dateVente.day.toString().padLeft(2, '0')}-${dateVente.month.toString().padLeft(2, '0')}-${dateVente.year}";
                          return Container(
                            decoration: BoxDecoration(
                                border: Border.all(width: 1),
                                borderRadius: BorderRadius.circular(10)),
                            margin: EdgeInsets.only(top: 10, left: 2, right: 2),
                            child: TextButton(
                              onPressed: () {},
                              child: Text(
                                  """ Le $dateVenteStr , vous avez vendu : ${ventes[index]["total"]}"""),
                            ),
                          );
                        },
                      ),
              ),
              if (ventes.isEmpty)
                Container(
                  child: Text("Aucune vente.",
                      style: TextStyle(
                        fontSize: 30,
                      )),
                ),
              Container(
                padding: EdgeInsets.all(10),
                height: 300,
                width: ventes.length * 70,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Container(
                    padding: EdgeInsets.all(10),
                    width: (ventes.length * 70) - 20,
                    height: 220,
                    child: BarChart(
                      BarChartData(
                        barGroups: ventes.map((vente) {
                          return BarChartGroupData(
                            x: ventes.indexOf(vente),
                            barRods: [
                              BarChartRodData(
                                toY: vente['total'],
                                color: Colors.blue,
                                width: 10,
                                gradient: LinearGradient(
                                  colors: [
                                    Colors.blue,
                                    // ignore: deprecated_member_use
                                    const Color.fromARGB(255, 173, 195, 213)
                                        // ignore: deprecated_member_use
                                        .withOpacity(0.5),
                                    Colors.black
                                  ],
                                  begin: Alignment.bottomCenter,
                                  end: Alignment.topCenter,
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                        titlesData: FlTitlesData(
                          rightTitles: AxisTitles(
                            sideTitles:
                                SideTitles(showTitles: true, reservedSize: 50),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          topTitles: AxisTitles(
                            sideTitles: SideTitles(showTitles: false),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              reservedSize: 50,
                              interval: 200,
                              getTitlesWidget: (value, meta) {
                                // Assurez-vous que 'value' est un index valide
                                if (value >= 0 && value < ventes.length) {
                                  var unevente = ventes[value.toInt()]
                                          ['date de vente']
                                      .toDate();
                                  String dateVenteStr =
                                      "${unevente.day.toString().padLeft(2, '0')}/${unevente.month.toString().padLeft(2, '0')}\n${unevente.year}";
                                  return Text("$dateVenteStr");
                                }
                                return Container(); // Retourne un conteneur vide si l'index n'est pas valide
                              },
                            ),
                          ),
                        ),
                        // Removed invalid 'lineBarsData' parameter
                      ),
                    ),
                  ),
                ),
              )
            ],
          ),
        ));
  }
}
