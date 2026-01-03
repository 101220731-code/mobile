import 'package:souqna/models/user.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart';
import '../models/cart.dart';

class DBHelper {
  // Singleton
  DBHelper._privateConstructor();
  static final DBHelper instance = DBHelper._privateConstructor();

  static DatabaseFactory? _dbFactory;
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;

    // Initialize ffi for desktop
    sqfliteFfiInit();
    _dbFactory = databaseFactoryFfi;

    final dbPath = join(await _getDatabasesPath(), 'souqna.db');

    _database = await _dbFactory!.openDatabase(dbPath,
        options: OpenDatabaseOptions(
          version: 1,
          onCreate: _createDB,
        ));

    return _database!;
  }

  Future<String> _getDatabasesPath() async {
    // Default path on desktop
    return '.';
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE cart_items(
        id TEXT PRIMARY KEY,
        name TEXT,
        price REAL,
        quantity INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE orders(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        phone TEXT,
        address TEXT,
        date TEXT
      )
    ''');

    await db.execute('''
      CREATE TABLE order_items(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        order_id INTEGER,
        product_id TEXT,
        name TEXT,
        price REAL,
        quantity INTEGER,
        FOREIGN KEY(order_id) REFERENCES orders(id)
      )
    ''');

    await db.execute('''
    CREATE TABLE IF NOT EXISTS user(
      name TEXT,
      email TEXT PRIMARY KEY,
      password TEXT,
      address TEXT,
      phone TEXT
    )
  ''');
  }

  // ===================== CART METHODS =====================
  Future<void> insertCartItem(CartItem item) async {
    final db = await database;
    await db.insert(
      'cart_items',
      item.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<CartItem>> getAllCartItems() async {
    final db = await database;
    final maps = await db.query('cart_items');
    return maps.map((map) => CartItem.fromMap(map)).toList();
  }

  Future<void> deleteCartItem(String id) async {
    final db = await database;
    await db.delete('cart_items', where: 'id = ?', whereArgs: [id]);
  }

  Future<void> clearCart() async {
    final db = await database;
    await db.delete('cart_items');
  }

  Future<void> clearUser() async {
    final db = await database;
    await db.delete('user'); // Remove the last signed-in user
  }

  // ===================== USER METHODS =====================
  // Insert or update user (keep only one user for simplicity)
  Future<void> insertOrUpdateUser(User user) async {
    final db = await database;
    await db.insert(
      'user', // must be the same as in CREATE TABLE
      user.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

// Get user by email
  Future<User?> getUserByEmail(String email) async {
    final db = await database;
    final res = await db.query(
      'user',
      where: 'email = ?',
      whereArgs: [email],
    );
    if (res.isEmpty) return null;

    return User.fromMap(res.first);
  }

  Future<User?> getLastSignedInUser() async {
    final db = await database;
    final res = await db.query('user', limit: 1);
    if (res.isNotEmpty) {
      return User.fromMap(res.first);
    }
    return null;
  }

  // In DBHelper class
// Get the current (last signed-in) user
  Future<User?> getUser() async {
    final db = await database;
    final res = await db.query('user'); // make sure your table name is 'user'
    if (res.isNotEmpty) {
      return User.fromMap(res.first);
    }
    return null;
  }

  // ===================== ORDER METHODS =====================
  Future<int> insertOrder({
    required String name,
    required String phone,
    required String address,
    required List<CartItem> items,
  }) async {
    final db = await database;

    int orderId = await db.insert('orders', {
      'name': name,
      'phone': phone,
      'address': address,
      'date': DateTime.now().toIso8601String(),
    });

    for (var item in items) {
      await db.insert('order_items', {
        'order_id': orderId,
        'product_id': item.id,
        'name': item.name,
        'price': item.price,
        'quantity': item.quantity,
      });
    }

    return orderId;
  }

  Future<List<Map<String, dynamic>>> getOrders() async {
    final db = await database;
    return await db.query('orders');
  }

  Future<List<Map<String, dynamic>>> getOrderItems(int orderId) async {
    final db = await database;
    return await db
        .query('order_items', where: 'order_id = ?', whereArgs: [orderId]);
  }

  Future<List<Map<String, dynamic>>> getAllOrders() async {
    final db = await database;
    return await db.query('orders');
  }
}
