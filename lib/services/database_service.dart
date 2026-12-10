import 'dart:convert';

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/booking.dart';

class DatabaseService {
  DatabaseService._();
  static final instance = DatabaseService._();
  Future<Database>? _db;

  Future<Database> get database => _db ??= _open();

  Future<Database> _open() async => openDatabase(
    join(await getDatabasesPath(), 'zaraa_v2.db'),
    version: 1,
    onCreate: (db, _) async {
      await db.execute(
        'CREATE TABLE bookings(code TEXT PRIMARY KEY, uid TEXT, data TEXT)',
      );
      await db.execute('CREATE TABLE cart(uid TEXT PRIMARY KEY, data TEXT)');
    },
  );

  Future<void> saveBooking(Booking b) async => (await database).insert(
    'bookings',
    {'code': b.code, 'uid': b.uid, 'data': jsonEncode(b.toMap())},
    conflictAlgorithm: ConflictAlgorithm.replace,
  );

  Future<List<Booking>> getBookings(String? uid) async {
    final rows = await (await database).query(
      'bookings',
      where: uid == null ? null : 'uid = ?',
      whereArgs: uid == null ? null : [uid],
    );
    return rows
        .map((r) => Booking.fromMap(jsonDecode(r['data'] as String)))
        .toList();
  }

  Future<void> deleteBooking(String code) async =>
      (await database).delete('bookings', where: 'code = ?', whereArgs: [code]);

  Future<void> saveCart(String uid, Map<String, int> cart) async =>
      (await database).insert('cart', {
        'uid': uid,
        'data': jsonEncode(cart),
      }, conflictAlgorithm: ConflictAlgorithm.replace);

  Future<Map<String, int>> loadCart(String uid) async {
    final r = await (await database).query(
      'cart',
      where: 'uid = ?',
      whereArgs: [uid],
    );
    if (r.isEmpty) return {};
    return Map<String, int>.from(jsonDecode(r.first['data'] as String));
  }
}
