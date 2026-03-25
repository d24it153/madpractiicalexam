import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:barcode_widget/barcode_widget.dart';
import '../models/loyalty_card.dart';
import '../providers/card_provider.dart';

class CardDetailScreen extends StatelessWidget {
  final LoyaltyCard card;

  const CardDetailScreen({Key? key, required this.card}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final cardNumber = Provider.of<CardProvider>(context, listen: false)
        .decryptCardNumber(card.encryptedCardNumber);

    return Scaffold(
      appBar: AppBar(
        title: Text(card.providerName),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () async {
              await Provider.of<CardProvider>(context, listen: false).deleteCard(card.id!);
              if (context.mounted) Navigator.pop(context);
            },
          )
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                card.providerName,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 40),
              // Display Barcode
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: BarcodeWidget(
                  barcode: Barcode.code128(),
                  data: cardNumber,
                  width: 300,
                  height: 100,
                  style: const TextStyle(fontSize: 18, letterSpacing: 2),
                ),
              ),
              const SizedBox(height: 40),
              // Display QR Code
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 10)],
                ),
                child: BarcodeWidget(
                  barcode: Barcode.qrCode(),
                  data: cardNumber,
                  width: 200,
                  height: 200,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
