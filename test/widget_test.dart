import 'package:flutter_test/flutter_test.dart';
import 'package:zaraa_makeup/providers/cart_provider.dart';
import 'package:zaraa_makeup/services/api_service.dart';

void main() {
  test('katalog bawaan berisi lima layanan', () {
    expect(ApiService.defaults.length, 5);
  });

  test('keranjang: tambah, kurang, hapus, total', () {
    // Gunakan data bawaan agar unit test tidak memerlukan koneksi Firebase.
    final service = ApiService.defaults.first;
    final cart = CartProvider()
      ..add(service)
      ..add(service);

    expect(cart.total, service.price * 2);
    expect(cart.itemCount, 2);

    cart.decrease(service.id);
    expect(cart.total, service.price);
    expect(cart.itemCount, 1);

    cart.remove(service.id);
    expect(cart.items, isEmpty);
    expect(cart.total, 0);
  });
}
