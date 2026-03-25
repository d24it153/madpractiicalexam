import 'package:flutter/material.dart';
import '../models/loyalty_card.dart';
import '../services/encryption_service.dart';
import '../services/notification_service.dart';

class CardProvider with ChangeNotifier {
  List<LoyaltyCard> _cards = [];
  bool _isLoading = false;

  List<LoyaltyCard> get cards => _cards;
  bool get isLoading => _isLoading;

  Future<void> loadCards() async {
    // Pure frontend: data is just kept in memory.
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addCard(String providerName, String cardNumber, DateTime? expirationDate) async {
    final encryptedNumber = EncryptionService.encrypt(cardNumber);
    
    final card = LoyaltyCard(
      id: DateTime.now().millisecondsSinceEpoch, // generate random ID
      providerName: providerName,
      encryptedCardNumber: encryptedNumber,
      expirationDate: expirationDate,
    );
    
    _cards.add(card);
    notifyListeners();
    
    await NotificationService.showNotification(
      title: 'Card Added',
      body: '\${providerName} card was successfully added!',
    );
  }

  Future<void> syncData() async {
    _isLoading = true;
    notifyListeners();
    
    // Pure frontend: mock a 2-second cloud sync delay
    await Future.delayed(const Duration(seconds: 2));
    
    // Mark them all as synced
    for (int i = 0; i < _cards.length; i++) {
        _cards[i] = LoyaltyCard(
          id: _cards[i].id,
          providerName: _cards[i].providerName,
          encryptedCardNumber: _cards[i].encryptedCardNumber,
          expirationDate: _cards[i].expirationDate,
          points: _cards[i].points,
          isSynced: true,
        );
    }
    
    _isLoading = false;
    notifyListeners();
  }

  Future<void> deleteCard(int id) async {
    _cards.removeWhere((card) => card.id == id);
    notifyListeners();
  }

  String decryptCardNumber(String encryptedCardNumber) {
     return EncryptionService.decrypt(encryptedCardNumber);
  }
}
