import 'package:devmoi/controller/paiement.dart';
import 'package:flutter/material.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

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
      ),
      body: Center(
        child: Column(
          children: [
            Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      keyboardType: TextInputType.phone,
                      decoration: InputDecoration(
                        labelText: 'Numéro de téléphone',
                        border: OutlineInputBorder(),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Veuillez entrer votre numéro de téléphone';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        setState(() {
                          phoneNumber = int.parse(value.trim());
                        });
                      },
                    ),
                  ],
                )),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  // Remplacez les valeurs par celles nécessaires
                  paymentService.processPayment(
                    merchantId: '0ecfc069-973d-4079-99ff-76646aee5094',
                    amount: '100.0',
                    currency: 'cdf',
                    customerNumber: '$phoneNumber',
                    transactionReference:
                        'txn_${DateTime.now().millisecondsSinceEpoch}',
                    callbackUrl: 'https://yourdomain.com/callback',
                  );
                }
              },
              child: Text('Effectuer un Paiement'),
            ),
          ],
        ),
      ),
    );
  }
}
