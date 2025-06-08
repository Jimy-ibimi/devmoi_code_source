import 'dart:convert';
import 'package:http/http.dart' as http;

class PaymentService {
  final String apiUrl = 'https://apis.payrouter.io/api/payment/transaction/';
  final String token =
      'Token 90e2d62f688d04abb5fd1324a7c0dfdb567436479775ed2c806b60ff28a7aa3b56e8f9ba6c98ac6b412d24c211d483b03c9d1ae2d3f3589bfb061c4fb75f0691'; // Remplacez par votre token

  Future<void> processPayment({
    required String merchantId,
    required String amount,
    required String currency,
    required String customerNumber,
    required String transactionReference,
    required String callbackUrl,
  }) async {
    final headers = {
      'Content-Type': 'application/json',
      'Authorization': token,
    };

    final body = jsonEncode({
      "merchant_id": merchantId,
      "amount": amount,
      "currency": currency,
      "customer_number": customerNumber,
      "operation": "debit",
      "service": "vodacom",
      "transaction_reference": 'txn_${DateTime.now().millisecondsSinceEpoch}',
      "callback_url": callbackUrl
    });

    try {
      final response = await http.post(
        Uri.parse(apiUrl),
        headers: headers,
        body: body,
      );

      if (response.statusCode == 200) {
        print('Response: ${response.body}');
        // Traitez la réponse ici
      } else {
        print('Error: ${response.statusCode}, ${response.body}');
      }
    } catch (e) {
      print('Error occurred: $e');
    }
  }
}
