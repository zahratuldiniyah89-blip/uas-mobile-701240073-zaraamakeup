import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/makeup_service.dart';

class ApiService {
  final _db = FirebaseFirestore.instance;
  static const List<MakeupService> defaults = [
    MakeupService(
        id: 1,
        name: 'Makeup Reguler',
        category: 'Makeup',
        price: 150000,
        description: 'Layanan makeup reguler untuk berbagai acara.',
        imageUrl: 'assets/images/catalog/reguler.jpg'),
    MakeupService(
        id: 2,
        name: 'Makeup Graduation',
        category: 'Makeup',
        price: 250000,
        description: 'Makeup spesial untuk acara kelulusan dan wisuda.',
        imageUrl: 'assets/images/catalog/graduation.jpg'),
    MakeupService(
        id: 3,
        name: 'Makeup Prewedding',
        category: 'Makeup',
        price: 500000,
        description: 'Makeup elegan untuk sesi foto prewedding.',
        imageUrl: 'assets/images/catalog/prewedding.jpg'),
    MakeupService(
        id: 4,
        name: 'Makeup Akad',
        category: 'Makeup',
        price: 1000000,
        description: 'Makeup khusus akad nikah dengan tampilan anggun.',
        imageUrl: 'assets/images/catalog/akad.jpg'),
    MakeupService(
        id: 5,
        name: 'Makeup Wedding',
        category: 'Makeup',
        price: 1500000,
        description: 'Paket makeup pengantin untuk hari pernikahan.',
        imageUrl: 'assets/images/catalog/wedding.jpg'),
  ];

  Future<List<MakeupService>> fetchServices() async {
    final snap = await _db.collection('services').orderBy('name').get();
    if (snap.docs.isEmpty) return defaults;
    return snap.docs
        .map((d) => MakeupService.fromJson(d.data()))
        .where((s) => s.isAvailable)
        .toList();
  }

  Stream<List<MakeupService>> watchServices() =>
      _db.collection('services').orderBy('name').snapshots().map((snap) {
        if (snap.docs.isEmpty) return defaults;
        return snap.docs
            .map((d) => MakeupService.fromJson(d.data()))
            .where((s) => s.isAvailable)
            .toList();
      });

  Future<void> seedDefaultsIfEmpty() async {
    final ref = _db.collection('services');
    final snap = await ref.limit(1).get();
    if (snap.docs.isNotEmpty) return;
    final batch = _db.batch();
    for (final service in defaults) {
      batch.set(ref.doc('${service.id}'), service.toJson());
    }
    await batch.commit();
  }
}
