import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/loyalty_card.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('loyalty_cards.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const integerType = 'INTEGER NOT NULL';
    const nullableTextType = 'TEXT';

    await db.execute('''
CREATE TABLE cards (
  id \$idType,
  providerName \$textType,
  encryptedCardNumber \$textType,
  expirationDate \$nullableTextType,
  points \$integerType,
  isSynced \$integerType
  )
''');
  }

  Future<LoyaltyCard> create(LoyaltyCard card) async {
    final db = await instance.database;
    final id = await db.insert('cards', card.toMap());
    return LoyaltyCard(
      id: id,
      providerName: card.providerName,
      encryptedCardNumber: card.encryptedCardNumber,
      expirationDate: card.expirationDate,
      points: card.points,
      isSynced: card.isSynced,
    );
  }

  Future<LoyaltyCard> readCard(int id) async {
    final db = await instance.database;
    final maps = await db.query(
      'cards',
      columns: ['id', 'providerName', 'encryptedCardNumber', 'expirationDate', 'points', 'isSynced'],
      where: 'id = ?',
      whereArgs: [id],
    );

    if (maps.isNotEmpty) {
      return LoyaltyCard.fromMap(maps.first);
    } else {
      throw Exception('ID \$id not found');
    }
  }

  Future<List<LoyaltyCard>> readAllCards() async {
    final db = await instance.database;
    final result = await db.query('cards');
    return result.map((json) => LoyaltyCard.fromMap(json)).toList();
  }

  Future<int> update(LoyaltyCard card) async {
    final db = await instance.database;
    return db.update(
      'cards',
      card.toMap(),
      where: 'id = ?',
      whereArgs: [card.id],
    );
  }

  Future<int> delete(int id) async {
    final db = await instance.database;
    return await db.delete(
      'cards',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
