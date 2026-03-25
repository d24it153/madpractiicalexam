import '../models/loyalty_card.dart';
import 'db_helper.dart';

class SyncService {
  static Future<int> syncCards() async {
    // Mock cloud sync
    final allCards = await DatabaseHelper.instance.readAllCards();
    final unsynced = allCards.where((c) => !c.isSynced).toList();
    
    if (unsynced.isEmpty) return 0;

    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    for (var card in unsynced) {
      final updatedCard = LoyaltyCard(
        id: card.id,
        providerName: card.providerName,
        encryptedCardNumber: card.encryptedCardNumber,
        expirationDate: card.expirationDate,
        points: card.points,
        isSynced: true, // marked as synced
      );
      await DatabaseHelper.instance.update(updatedCard);
    }
    
    return unsynced.length;
  }
}
