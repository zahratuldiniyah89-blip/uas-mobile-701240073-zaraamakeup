import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../models/booking.dart';
import '../services/database_service.dart';
import '../widgets/service_card.dart';
import 'catalog_admin_screen.dart';

const statuses = [
  'Menunggu Konfirmasi',
  'Dikonfirmasi',
  'Selesai',
  'Dibatalkan'
];

class HistoryScreen extends StatefulWidget {
  final bool admin;
  const HistoryScreen({super.key, this.admin = false});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  final uid = FirebaseAuth.instance.currentUser!.uid;
  late final Stream<QuerySnapshot<Map<String, dynamic>>> _stream;

  @override
  void initState() {
    super.initState();
    final all = FirebaseFirestore.instance.collection('bookings');
    _stream =
        (widget.admin ? all : all.where('uid', isEqualTo: uid)).snapshots();
  }

  Future<void> _deleteBooking(String code, String customerName) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus riwayat booking?'),
        content: Text(
          widget.admin
              ? 'Booking $code milik $customerName akan dihapus permanen dari data booking.'
              : 'Riwayat booking $code akan dihapus dari akun kamu. Tindakan ini tidak dapat dibatalkan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Batal'),
          ),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(dialogContext, true),
            icon: const Icon(Icons.delete_outline),
            label: const Text('Ya, hapus'),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await FirebaseFirestore.instance
          .collection('bookings')
          .doc(code)
          .delete();
      if (!kIsWeb) {
        await DatabaseService.instance.deleteBooking(code);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Riwayat booking berhasil dihapus.')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Gagal menghapus booking. Periksa koneksi dan izin akun: $e',
          ),
        ),
      );
    }
  }

  Future<void> _setStatus(String code, String status) async {
    try {
      await FirebaseFirestore.instance
          .doc('bookings/$code')
          .update({'status': status});
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Gagal memperbarui: $e')));
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title:
              Text(widget.admin ? 'Admin - Data Booking' : 'Riwayat Booking'),
          actions: [
            if (widget.admin) ...[
              IconButton(
                  tooltip: 'Kelola katalog',
                  onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const CatalogAdminScreen())),
                  icon: const Icon(Icons.storefront_outlined)),
              IconButton(
                  tooltip: 'Logout',
                  onPressed: () => FirebaseAuth.instance.signOut(),
                  icon: const Icon(Icons.logout)),
            ],
          ],
        ),
        body: StreamBuilder(
          stream: _stream,
          builder: (_, s) {
            if (s.hasError) {
              if (kIsWeb) {
                return Center(
                    child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Text(
                      'Tidak dapat memuat booking dari Firebase: ${s.error}'),
                ));
              }
              // Cadangan: tampilkan data SQLite
              return FutureBuilder<List<Booking>>(
                future: DatabaseService.instance
                    .getBookings(widget.admin ? null : uid),
                builder: (_, c) => c.hasData
                    ? _list(c.data!, offline: true)
                    : const Center(child: CircularProgressIndicator()),
              );
            }
            if (!s.hasData)
              return const Center(child: CircularProgressIndicator());
            final data =
                s.data!.docs.map((d) => Booking.fromMap(d.data())).toList();
            if (!kIsWeb) {
              for (final b in data) {
                DatabaseService.instance.saveBooking(b);
              }
            }
            return _list(data);
          },
        ),
      );

  Widget _list(List<Booking> data, {bool offline = false}) {
    if (data.isEmpty) return const Center(child: Text('Belum ada booking.'));
    data.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return ListView(padding: const EdgeInsets.all(12), children: [
      if (offline)
        const Text('Server tidak dapat diakses, menampilkan data lokal.'),
      for (final b in data)
        Card(
          color: Colors.white,
          child: ExpansionTile(
            title: Text('${b.code} - ${b.customerName}'),
            subtitle: Text('${b.status} | ${rupiah(b.total)}'),
            childrenPadding: const EdgeInsets.all(16),
            children: [
              Text(
                  'Jadwal: ${b.schedule}\nHP: ${b.phone}\nAlamat: ${b.address}\n'
                  'Bayar: ${b.paymentMethod}\nItem: ${b.items}'),
              if (!offline) ...[
                if (widget.admin)
                  DropdownButton<String>(
                    value: b.status,
                    items: [
                      for (final v in statuses)
                        DropdownMenuItem(value: v, child: Text(v))
                    ],
                    onChanged: (v) {
                      if (v != null) _setStatus(b.code, v);
                    },
                  ),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton.icon(
                    onPressed: () => _deleteBooking(b.code, b.customerName),
                    icon: const Icon(Icons.delete_outline, color: Colors.red),
                    label: const Text(
                      'Hapus riwayat',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
    ]);
  }
}
