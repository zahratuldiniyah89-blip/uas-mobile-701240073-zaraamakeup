
import 'package:flutter_test/flutter_test.dart';
import 'package:zaraa_makeup/models/booking.dart';
import 'package:zaraa_makeup/models/makeup_service.dart';

void main() {
  group('Pengujian Model Booking', () {
    test('Booking berhasil dikonversi ke Map dan dibaca kembali', () {
      const booking = Booking(
        uid: 'user123',
        code: 'ZARA001',
        customerName: 'Dina',
        phone: '081234567890',
        address: 'Jambi',
        schedule: '20 Desember 2026',
        paymentMethod: 'Transfer Bank',
        items: 'Makeup Wedding',
        total: 1500000,
        status: 'Menunggu Konfirmasi',
        createdAt: '2026-12-13',
      );

      final map = booking.toMap();
      final result = Booking.fromMap(map);

      expect(result.uid, booking.uid);
      expect(result.code, booking.code);
      expect(result.customerName, booking.customerName);
      expect(result.phone, booking.phone);
      expect(result.address, booking.address);
      expect(result.schedule, booking.schedule);
      expect(result.paymentMethod, booking.paymentMethod);
      expect(result.items, booking.items);
      expect(result.total, booking.total);
      expect(result.status, booking.status);
      expect(result.createdAt, booking.createdAt);
    });
  });

  group('Pengujian Model MakeupService', () {
    test('MakeupService berhasil dikonversi ke JSON dan dibaca kembali', () {
      const service = MakeupService(
        id: 1,
        name: 'Wedding Makeup',
        category: 'Wedding',
        price: 1500000,
        description: 'Paket rias pengantin',
        imageUrl: 'https://example.com/makeup.jpg',
        rating: 4.9,
        isAvailable: true,
      );

      final json = service.toJson();
      final result = MakeupService.fromJson(json);

      expect(result.id, service.id);
      expect(result.name, service.name);
      expect(result.category, service.category);
      expect(result.price, service.price);
      expect(result.description, service.description);
      expect(result.imageUrl, service.imageUrl);
      expect(result.rating, service.rating);
      expect(result.isAvailable, service.isAvailable);
    });

    test('MakeupService menggunakan nilai default jika data kosong', () {
      final service = MakeupService.fromJson({});

      expect(service.id, 0);
      expect(service.name, 'Paket Makeup');
      expect(service.category, 'Makeup');
      expect(service.price, 0);
      expect(service.rating, 4.8);
      expect(service.isAvailable, true);
    });
  });
}
