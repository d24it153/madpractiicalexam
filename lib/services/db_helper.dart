import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/loyalty_card.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  DatabaseHelper._init();

  Future<LoyaltyCard> create(LoyaltyCard card) async {
    final prefs = await SharedPreferences.getInstance();
    final cards = await readAllCards();
    
    // Auto increment ID
    int nextId = 1;
    if (cards.isNotEmpty) {
      nextId = cards.map((c) => c.id ?? 0).reduce((a, b) => a > b ? a : b) + 1;
    }
    
    final newCard = LoyaltyCard(
      id: nextId,
      providerName: card.providerName,
      encryptedCardNumber: card.encryptedCardNumber,
      expirationDate: card.expirationDate,
      points: card.points,
      isSynced: card.isSynced,
    );
    
    cards.add(newCard);
    
    List<String> jsonList = cards.map((c) => jsonEncode(c.toMap())).toList();
    await prefs.setStringList('cards_db', jsonList);
    
    return newCard;
  }

  Future<LoyaltyCard> readCard(int id) async {
    final cards = await readAllCards();
    return cards.firstWhere((c) => c.id == id, orElse: () => throw Exception('ID \$id not found'));
  }

  Future<List<LoyaltyCard>> readAllCards() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? jsonList = prefs.getStringList('cards_db');
    
    if (jsonList == null) return [];
    
    return jsonList.map((jsonStr) => LoyaltyCard.fromMap(jsonDecode(jsonStr))).toList();
  }

  Future<int> update(LoyaltyCard card) async {
    final prefs = await SharedPreferences.getInstance();
    final cards = await readAllCards();
    
    final index = cards.indexWhere((c) => c.id == card.id);
    if (index != -1) {
      cards[index] = card;
      List<String> jsonList = cards.map((c) => jsonEncode(c.toMap())).toList();
      await prefs.setStringList('cards_db', jsonList);
      return 1;
    }
    return 0;
  }

  Future<int> delete(int id) async {
    final prefs = await SharedPreferences.getInstance();
    final cards = await readAllCards();
    
    cards.removeWhere((c) => c.id == id);
    List<String> jsonList = cards.map((c) => jsonEncode(c.toMap())).toList();
    await prefs.setStringList('cards_db', jsonList);
    
    return 1;
  }

  Future close() async {
    // No-op for SharedPreferences
  }
}
