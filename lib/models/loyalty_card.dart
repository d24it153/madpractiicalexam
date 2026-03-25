class LoyaltyCard {
  final int? id;
  final String providerName;
  final String encryptedCardNumber;
  final DateTime? expirationDate;
  final int points;
  final bool isSynced;

  LoyaltyCard({
    this.id,
    required this.providerName,
    required this.encryptedCardNumber,
    this.expirationDate,
    this.points = 0,
    this.isSynced = false,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'providerName': providerName,
      'encryptedCardNumber': encryptedCardNumber,
      'expirationDate': expirationDate?.toIso8601String(),
      'points': points,
      'isSynced': isSynced ? 1 : 0,
    };
  }

  factory LoyaltyCard.fromMap(Map<String, dynamic> map) {
    return LoyaltyCard(
      id: map['id'],
      providerName: map['providerName'],
      encryptedCardNumber: map['encryptedCardNumber'],
      expirationDate: map['expirationDate'] != null ? DateTime.parse(map['expirationDate']) : null,
      points: map['points'],
      isSynced: map['isSynced'] == 1,
    );
  }
}
