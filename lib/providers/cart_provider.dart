import 'package:flutter/foundation.dart';

import '../models/makeup_service.dart';
import '../services/api_service.dart';
import '../services/database_service.dart';

class CartLine {
  final MakeupService service;
  int quantity;
  CartLine({required this.service, this.quantity = 1});
  int get subtotal => service.price * quantity;
}

class CartProvider extends ChangeNotifier {
  final Map<int, CartLine> _items = {};
  List<CartLine> get items => _items.values.toList();
  int get itemCount =>
      _items.values.fold(0, (sum, line) => sum + line.quantity);
  int get total => _items.values.fold(0, (sum, line) => sum + line.subtotal);

  String? _uid;

  // Pulihkan keranjang milik akun yang sedang login.
  Future<void> load(String uid) async {
    _uid = uid;
    _items.clear();
    // Keranjang lokal SQLite hanya digunakan pada Android/iOS/desktop.
    // Flutter Web menggunakan keranjang sementara di memori.
    final saved = kIsWeb
        ? <String, int>{}
        : await DatabaseService.instance.loadCart(uid);
    for (final s in await ApiService().fetchServices()) {
      final q = saved['${s.id}'];
      if (q != null) _items[s.id] = CartLine(service: s, quantity: q);
    }
    notifyListeners();
  }

  @override
  void notifyListeners() {
    super.notifyListeners();
    if (_uid != null && !kIsWeb) {
      DatabaseService.instance.saveCart(_uid!, {
        for (final e in _items.entries) '${e.key}': e.value.quantity,
      });
    }
  }

  void add(MakeupService service) {
    if (_items.containsKey(service.id)) {
      _items[service.id]!.quantity++;
    } else {
      _items[service.id] = CartLine(service: service);
    }
    notifyListeners();
  }

  void increase(int id) {
    if (_items.containsKey(id)) _items[id]!.quantity++;
    notifyListeners();
  }

  void decrease(int id) {
    if (!_items.containsKey(id)) return;
    if (_items[id]!.quantity <= 1) {
      _items.remove(id);
    } else {
      _items[id]!.quantity--;
    }
    notifyListeners();
  }

  void remove(int id) {
    _items.remove(id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
