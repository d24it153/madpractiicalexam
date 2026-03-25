import 'package:flutter/material.dart';
import '../models/loyalty_card.dart';
import '../services/db_helper.dart';
import '../services/encryption_service.dart';
import '../services/notification_service.dart';
import '../services/sync_service.dart';

class CardProvider with ChangeNotifier {
  List<LoyaltyCard> _cards = [];
  bool _isLoading = false;

  List<LoyaltyCard> get cards => _cards;
  bool get isLoading => _isLoading;

  Future<void> loadCards() async {
    _isLoading = true;
    notifyListeners();

    _cards = await DatabaseHelper.instance.readAllCards();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addCard(String providerName, String cardNumber, DateTime? expirationDate) async {
    final encryptedNumber = EncryptionService.encrypt(cardNumber);
    final card = LoyaltyCard(
      providerName: providerName,
      encryptedCardNumber: encryptedNumber,
      expirationDate: expirationDate,
    );
    final newCard = await DatabaseHelper.instance.create(card);
    _cards.add(newCard);
    notifyListeners();
    
    await NotificationService.showNotification(
      title: 'Card Added',
      body: '\${providerName} card was successfully added!',
    );
  }

  Future<void> syncData() async {
    _isLoading = true;
    notifyListeners();
    
    await SyncService.syncCards();
    await loadCards(); // Reload to get updated sync status
  }

  Future<void> deleteCard(int id) async {
    await DatabaseHelper.instance.delete(id);
    _cards.removeWhere((card) => card.id == id);
    notifyListeners();
  }
  
  String decryptCardNumber(String encryptedCardNumber) {
     return EncryptionService.decrypt(encryptedCardNumber);
  }
}
