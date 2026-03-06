import 'package:devmoi/controller/databaseVente.dart';
import 'package:flutter/material.dart';
import 'package:material_charts/material_charts.dart';

class Ventejournalier extends StatefulWidget {
  final Map<String, dynamic> etablissement;
  const Ventejournalier({super.key, required this.etablissement});

  @override
  State<Ventejournalier> createState() => _VentejournalierState();
}

class _VentejournalierState extends State<Ventejournalier> {
  bool loading = true;
  List<Map<String, dynamic>> ventes = [];
  List<BarChartData> barData = [];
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
        for (var vente in ventes) {
          var jour = vente['date de vente'].toDate();
          String formattedDate =
              "${jour.day.toString().padLeft(2, '0')}-${jour.month.toString().padLeft(2, '0')}-${jour.year}";
          barData.add(BarChartData(
            value: vente['total'].toDouble(),
            label: formattedDate,
          ));
        }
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
                    child: MaterialBarChart(
                      data: barData,
                      width: 450,
                      height: 300,
                      style: BarChartStyle(
                        barColor: Colors.blue,
                        backgroundColor: Colors.transparent,
                        gridColor: Colors.grey,
                        barSpacing: 0.30,
                        cornerRadius: 8.0,
                        gradientEffect: false,
                        labelStyle: TextStyle(
                          color: Colors.black,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                        valueStyle: TextStyle(
                          color: Colors.black,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                        animationDuration: Duration(milliseconds: 2000),
                        animationCurve: Curves.easeOutCubic,
                      ),
                      showGrid: true,
                      showValues: true,
                      interactive: true,
                      padding: EdgeInsets.all(20),
                      onAnimationComplete: () {
                        print('Product Categories animation completed!');
                      },
                    ),
                  ),
                ),
              )
            ],
          ),
        ));
  }
}
