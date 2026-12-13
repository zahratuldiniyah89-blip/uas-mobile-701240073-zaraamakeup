import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:provider/provider.dart';

import '../models/booking.dart';
import '../providers/cart_provider.dart';
import '../services/database_service.dart';
import '../widgets/service_card.dart';
import 'history_screen.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});
  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _key = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  final _schedule = TextEditingController();
  String _payment = 'Transfer Bank';
  bool _saving = false;

  
Future<void> _submit() async {
  FocusScope.of(context).unfocus();

  if (!_key.currentState!.validate()) return;

  final cart = context.read<CartProvider>();
  if (cart.items.isEmpty) return;

  setState(() => _saving = true);

  try {
    final now = DateTime.now();
    final code = 'ZRM-${now.millisecondsSinceEpoch}';

    final booking = Booking(
      code: code,
      uid: FirebaseAuth.instance.currentUser!.uid,
      customerName: _name.text.trim(),
      phone: _phone.text.trim(),
      address: _address.text.trim(),
      schedule: _schedule.text.trim(),
      paymentMethod: _payment,
      items: cart.items
          .map((e) => '${e.service.name} x${e.quantity}')
          .join(', '),
      total: cart.total,
      status: 'Menunggu Konfirmasi',
      createdAt: now.toIso8601String(),
    );

    var synced = false;

    try {
      await FirebaseFirestore.instance
          .collection('bookings')
          .doc(code)
          .set(booking.toMap())
          .timeout(const Duration(seconds: 8));

      synced = true;
    } catch (e) {
      debugPrint('Penyimpanan Firebase gagal: $e');
    }

    if (!kIsWeb) {
      await DatabaseService.instance.saveBooking(booking);
    } else if (!synced) {
      throw Exception(
        'Booking gagal disimpan ke Firebase. Periksa koneksi internet.',
      );
    }

    cart.clear();

    if (!mounted) return;

    await showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(
          synced ? 'Booking berhasil!' : 'Booking tersimpan lokal',
        ),
        content: Text(
          synced
              ? 'Kode booking kamu: $code\nBooking berhasil dikirim ke admin.'
              : 'Kode booking kamu: $code\nBooking tersimpan di perangkat, tetapi belum terkirim ke admin. Hubungi admin untuk konfirmasi.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Selesai'),
          ),
        ],
      ),
    );

    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HistoryScreen()),
        (route) => route.isFirst,
      );
    }
  } catch (e) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan booking: $e')),
      );
    }
  } finally {
    if (mounted) setState(() => _saving = false);
  }
}


  Future<void> _pickSchedule() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 1)),
      firstDate: now.add(const Duration(days: 1)),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (d == null || !mounted) return;
    final t = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 8, minute: 0),
    );
    if (t == null || !mounted) return;
    _schedule.text = '${d.day}/${d.month}/${d.year} ${t.format(context)}';
  }

  String? _required(String? value) =>
      value == null || value.trim().isEmpty ? 'Bagian ini wajib diisi' : null;

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout Booking')),
      body: Form(
        key: _key,
        child: ListView(
          padding: const EdgeInsets.all(18),
          children: [
            const Text(
              'Data Pemesan',
              style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'Nama pemesan'),
              validator: _required,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Nomor HP / WhatsApp',
              ),
              validator: (v) {
                if (v == null ||
                    !RegExp(r'^08[0-9]{8,13}$').hasMatch(v.trim())) {
                  return 'Gunakan nomor Indonesia, contoh 081234567890';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _address,
              maxLines: 2,
              decoration: const InputDecoration(
                labelText: 'Alamat / lokasi makeup',
              ),
              validator: _required,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _schedule,
              readOnly: true,
              onTap: _pickSchedule,
              decoration: const InputDecoration(labelText: 'Pilih jadwal'),
              validator: _required,
            ),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _payment,
              decoration: const InputDecoration(labelText: 'Metode pembayaran'),
              items: const [
                'Transfer Bank',
                'QRIS',
                'Bayar Tunai',
              ].map((v) => DropdownMenuItem(value: v, child: Text(v))).toList(),
              onChanged: (v) => setState(() => _payment = v ?? 'Transfer Bank'),
            ),
            const SizedBox(height: 22),
            Text(
              'Total pembayaran: ${rupiah(cart.total)}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _saving ? null : _submit,
              child: Text(_saving ? 'Menyimpan...' : 'KONFIRMASI BOOKING'),
            ),
          ],
        ),
      ),
    );
  }
}
