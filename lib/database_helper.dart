import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:testproject/models/product.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'abbru_cart.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) {
        return db.execute(
          'CREATE TABLE cart(id TEXT PRIMARY KEY, name TEXT, price REAL, image TEXT, quantity INTEGER)',
        );
      },
    );
  }

  Future<void> addToCart(Product product) async {
    final db = await database;
    // Check if item already exists
    List<Map> maps = await db.query('cart', where: 'id = ?', whereArgs: [product.id]);
    if (maps.isNotEmpty) {
      int newQty = maps[0]['quantity'] + 1;
      await db.update('cart', {'quantity': newQty}, where: 'id = ?', whereArgs: [product.id]);
    } else {
      await db.insert(
        'cart',
        {
          'id': product.id,
          'name': product.name,
          'price': product.price,
          'image': product.images.isNotEmpty ? product.images[0] : '',
          'quantity': 1,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }

  Future<List<Map<String, dynamic>>> getCartItems() async {
    final db = await database;
    return await db.query('cart');
  }

  Future<void> removeFromCart(String id) async {
    final db = await database;
    await db.delete('cart', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> updateQuantity(String id, int quantity) async {
    final db = await database;
    await db.update('cart', {'quantity': quantity}, where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clearCart() async {
    final db = await database;
    await db.delete('cart');
  }
}
