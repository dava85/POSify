import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/product.dart';
import '../models/order.dart';
import '../models/order_item.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();

  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('pos.db');
    return _database!;
  }

 Future<Database> _initDB(String filePath) async {
  final dbPath = await getDatabasesPath();
  final path = join(dbPath, filePath);

  return await openDatabase(
    path,
    version: 2,

    onCreate: _createDB,
    
    onUpgrade: (db, oldVersion, newVersion) async {

      if (oldVersion < 2) {

        await db.execute('''
        CREATE TABLE orders(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          date TEXT,
          total INTEGER
        )
        ''');

        await db.execute('''
        CREATE TABLE order_items(
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          order_id INTEGER,
          product_name TEXT,
          qty INTEGER,
          price INTEGER
        )
        ''');
      }
    },
  );
}

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE products(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        price INTEGER,
        stock INTEGER,
        image TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE orders(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT,
        total INTEGER
      )
      ''');
    await db.execute('''
      CREATE TABLE order_items(
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        order_id INTEGER,
        product_name TEXT,
        qty INTEGER,
        price INTEGER
      )
      ''');
  }

  Future<int> insertProduct(Product product) async {
    final db = await instance.database;

    return await db.insert('products', product.toMap());
  }

  Future<List<Product>> getProducts() async {
    final db = await instance.database;

    final result = await db.query('products');

    return result.map((e) => Product.fromMap(e)).toList();
  }

  Future<int> deleteProduct(int id) async {
    final db = await instance.database;

    return await db.delete(
      'products',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
  Future<int> updateProduct(Product product) async {
    final db = await instance.database;

    return await db.update(
      'products',
      product.toMap(),
      where: 'id = ?',
      whereArgs: [product.id],
    );
  }
  Future<int> reduceStock(int productId, int qty) async {
    final db = await instance.database;

    return await db.rawUpdate('''
      UPDATE products
      SET stock = stock - ?
      WHERE id = ? AND stock >= ?
    ''', [qty, productId, qty]);
  }
  Future<int> createOrder(OrderModel order) async {
    final db = await instance.database;

    return await db.insert('orders', order.toMap());
  }
  Future<void> createOrderItem(OrderItem item) async {
    final db = await instance.database;

    await db.insert('order_items', item.toMap());
  }
  Future<List<OrderModel>> getOrders() async {
    final db = await instance.database;

    final result = await db.query(
      'orders',
      orderBy: 'id DESC',
    );

    return result.map((e) => OrderModel.fromMap(e)).toList();
  }
  Future<List<OrderItem>> getOrderItems(int orderId) async {
    final db = await instance.database;

    final result = await db.query(
      'order_items',
      where: 'order_id = ?',
      whereArgs: [orderId],
    );

    return result.map((e) => OrderItem.fromMap(e)).toList();
  }
}