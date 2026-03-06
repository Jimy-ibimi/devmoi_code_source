import 'package:devmoi/controller/paiement.dart';
import 'package:flutter/material.dart';

class PaymentPage extends StatefulWidget {
  final int montant;
  const PaymentPage({super.key, required this.montant});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  final PaymentService paymentService = PaymentService();

  int phoneNumber = 0;

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Paiement'),
        backgroundColor: Colors.blue,
      ),
      body: Center(
        child: Text(
          "vous devrez payer ${widget.montant} FC pour l'abonnement de votre établissement a ce numero de téléphone : 00243 82 110 44 26."
          "Veuillez envoyer le montant de l'abonnement a ce numéro de téléphone et vous allez nous envoyez le capture pour finaliser l'abonnement."
          "Merci de votre compréhension",
          style: TextStyle(
              color: Colors.blue, fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
