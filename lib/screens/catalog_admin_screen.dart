import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../models/makeup_service.dart';
import '../services/api_service.dart';

class CatalogAdminScreen extends StatefulWidget {
  const CatalogAdminScreen({super.key});
  @override
  State<CatalogAdminScreen> createState() => _CatalogAdminScreenState();
}

class _CatalogAdminScreenState extends State<CatalogAdminScreen> {
  final _db = FirebaseFirestore.instance;
  bool _initializing = true;
  static const _images = <String, String>{
    'Makeup Reguler': 'assets/images/catalog/reguler.jpg',
    'Graduation': 'assets/images/catalog/graduation.jpg',
    'Prewedding': 'assets/images/catalog/prewedding.jpg',
    'Akad': 'assets/images/catalog/akad.jpg',
    'Wedding': 'assets/images/catalog/wedding.jpg',
  };

  @override
  void initState() {
    super.initState();
    _initializeCatalog();
  }

  Future<void> _initializeCatalog() async {
    try {
      await ApiService().seedDefaultsIfEmpty();
    } catch (e) {
      _message('Gagal menyiapkan katalog: $e');
    } finally {
      if (mounted) setState(() => _initializing = false);
    }
  }

  void _message(String message) {
    if (mounted)
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _openForm({MakeupService? service}) async {
    final formKey = GlobalKey<FormState>();
    final name = TextEditingController(text: service?.name ?? '');
    final category = TextEditingController(text: service?.category ?? 'Makeup');
    final price =
        TextEditingController(text: service == null ? '' : '${service.price}');
    final description = TextEditingController(text: service?.description ?? '');
    final imageUrlController =
        TextEditingController(text: service?.imageUrl ?? _images.values.first);
    String imageUrl = imageUrlController.text;
    bool available = service?.isAvailable ?? true;
    bool saving = false;

    await showDialog<void>(
        context: context,
        builder: (dialogContext) => StatefulBuilder(
              builder: (context, setDialogState) => AlertDialog(
                title:
                    Text(service == null ? 'Tambah Layanan' : 'Edit Layanan'),
                content: SizedBox(
                    width: 480,
                    child: SingleChildScrollView(
                        child: Form(
                      key: formKey,
                      child: Column(mainAxisSize: MainAxisSize.min, children: [
                        TextFormField(
                            controller: name,
                            decoration: const InputDecoration(
                                labelText: 'Nama layanan'),
                            validator: (v) => v == null || v.trim().isEmpty
                                ? 'Nama wajib diisi'
                                : null),
                        const SizedBox(height: 10),
                        TextFormField(
                            controller: category,
                            decoration:
                                const InputDecoration(labelText: 'Kategori'),
                            validator: (v) => v == null || v.trim().isEmpty
                                ? 'Kategori wajib diisi'
                                : null),
                        const SizedBox(height: 10),
                        TextFormField(
                            controller: price,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(
                                labelText: 'Harga (contoh: 250000)',
                                prefixText: 'Rp '),
                            validator: (v) {
                              final parsed = int.tryParse((v ?? '')
                                  .replaceAll('.', '')
                                  .replaceAll(',', '')
                                  .trim());
                              return parsed == null || parsed <= 0
                                  ? 'Masukkan harga lebih dari 0'
                                  : null;
                            }),
                        const SizedBox(height: 10),
                        TextFormField(
                            controller: description,
                            minLines: 2,
                            maxLines: 4,
                            decoration: const InputDecoration(
                                labelText: 'Deskripsi layanan'),
                            validator: (v) => v == null || v.trim().isEmpty
                                ? 'Deskripsi wajib diisi'
                                : null),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: imageUrlController,
                          keyboardType: TextInputType.url,
                          decoration: const InputDecoration(
                            labelText: 'URL foto katalog',
                            hintText: 'https://.../foto.jpg',
                            helperText:
                                'Tempel tautan gambar langsung (JPG, PNG, atau WebP).',
                            prefixIcon: Icon(Icons.link),
                          ),
                          validator: (value) {
                            final text = (value ?? '').trim();
                            if (text.isEmpty) return 'URL foto wajib diisi';
                            final uri = Uri.tryParse(text);
                            if (uri == null ||
                                !uri.hasScheme ||
                                (uri.scheme != 'https' &&
                                    uri.scheme != 'http') ||
                                uri.host.isEmpty) {
                              return 'Masukkan URL gambar http/https yang valid';
                            }
                            return null;
                          },
                          onChanged: (value) =>
                              setDialogState(() => imageUrl = value.trim()),
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: imageUrl.startsWith('http')
                              ? Image.network(
                                  imageUrl,
                                  height: 130,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => const SizedBox(
                                    height: 90,
                                    child: Center(
                                        child: Text(
                                            'Pratinjau foto tidak dapat dimuat. Periksa URL gambar.')),
                                  ),
                                )
                              : Image.asset(
                                  imageUrl,
                                  height: 130,
                                  width: double.infinity,
                                  fit: BoxFit.cover,
                                ),
                        ),
                        SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('Layanan tersedia'),
                            value: available,
                            onChanged: (v) =>
                                setDialogState(() => available = v)),
                      ]),
                    ))),
                actions: [
                  TextButton(
                      onPressed:
                          saving ? null : () => Navigator.pop(dialogContext),
                      child: const Text('Batal')),
                  FilledButton(
                      onPressed: saving
                          ? null
                          : () async {
                              if (!formKey.currentState!.validate()) return;
                              final parsedPrice = int.parse(price.text
                                  .replaceAll('.', '')
                                  .replaceAll(',', '')
                                  .trim());
                              setDialogState(() => saving = true);
                              try {
                                final id = service?.id ??
                                    DateTime.now().microsecondsSinceEpoch;
                                final item = MakeupService(
                                    id: id,
                                    name: name.text.trim(),
                                    category: category.text.trim(),
                                    price: parsedPrice,
                                    description: description.text.trim(),
                                    imageUrl: imageUrlController.text.trim(),
                                    isAvailable: available);
                                await _db
                                    .collection('services')
                                    .doc('$id')
                                    .set(item.toJson());
                                if (dialogContext.mounted)
                                  Navigator.pop(dialogContext);
                                _message(service == null
                                    ? 'Layanan berhasil ditambahkan.'
                                    : 'Perubahan layanan berhasil disimpan.');
                              } catch (e) {
                                setDialogState(() => saving = false);
                                _message(
                                    'Gagal menyimpan layanan. Periksa koneksi dan izin Firestore: $e');
                              }
                            },
                      child: saving
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2))
                          : const Text('Simpan')),
                ],
              ),
            ));
    name.dispose();
    category.dispose();
    price.dispose();
    description.dispose();
    imageUrlController.dispose();
  }

  Future<void> _delete(MakeupService service) async {
    final yes = await showDialog<bool>(
        context: context,
        builder: (c) => AlertDialog(
              title: const Text('Hapus layanan?'),
              content: Text(
                  'Layanan "${service.name}" akan dihapus dari katalog pelanggan.'),
              actions: [
                TextButton(
                    onPressed: () => Navigator.pop(c, false),
                    child: const Text('Batal')),
                FilledButton(
                    onPressed: () => Navigator.pop(c, true),
                    child: const Text('Hapus'))
              ],
            ));
    if (yes != true) return;
    try {
      await _db.collection('services').doc('${service.id}').delete();
      _message('Layanan berhasil dihapus.');
    } catch (e) {
      _message('Gagal menghapus layanan: $e');
    }
  }

  Future<void> _toggle(MakeupService service, bool value) async {
    try {
      await _db
          .collection('services')
          .doc('${service.id}')
          .update({'isAvailable': value});
    } catch (e) {
      _message('Gagal mengubah status: $e');
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Kelola Katalog')),
        floatingActionButton: FloatingActionButton.extended(
            onPressed: () => _openForm(),
            icon: const Icon(Icons.add),
            label: const Text('Tambah Layanan')),
        body: _initializing
            ? const Center(child: CircularProgressIndicator())
            : StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: _db.collection('services').orderBy('name').snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasError)
                    return Center(
                        child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Text(
                                'Katalog tidak dapat dimuat: ${snapshot.error}')));
                  if (!snapshot.hasData)
                    return const Center(child: CircularProgressIndicator());
                  final services = snapshot.data!.docs
                      .map((d) => MakeupService.fromJson(d.data()))
                      .toList();
                  if (services.isEmpty)
                    return const Center(
                        child:
                            Text('Belum ada layanan. Tekan Tambah Layanan.'));
                  return LayoutBuilder(builder: (context, constraints) {
                    final columns = constraints.maxWidth > 1000
                        ? 3
                        : constraints.maxWidth > 620
                            ? 2
                            : 1;
                    return GridView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 90),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: columns,
                            crossAxisSpacing: 14,
                            mainAxisSpacing: 14,
                            mainAxisExtent: 270),
                        itemCount: services.length,
                        itemBuilder: (_, i) {
                          final s = services[i];
                          return Card(
                              clipBehavior: Clip.antiAlias,
                              child: Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Row(children: [
                                    SizedBox(
                                        width: 100,
                                        height: double.infinity,
                                        child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            child: s.imageUrl.startsWith('http')
                                                ? Image.network(
                                                    s.imageUrl,
                                                    fit: BoxFit.cover,
                                                    errorBuilder:
                                                        (_, __, ___) =>
                                                            const ColoredBox(
                                                      color: Color(0xFFF2E5E2),
                                                      child: Icon(
                                                          Icons.image_outlined,
                                                          size: 40),
                                                    ),
                                                  )
                                                : Image.asset(
                                                    s.imageUrl,
                                                    fit: BoxFit.cover,
                                                    errorBuilder:
                                                        (_, __, ___) =>
                                                            const ColoredBox(
                                                      color: Color(0xFFF2E5E2),
                                                      child: Icon(
                                                          Icons.image_outlined,
                                                          size: 40),
                                                    ),
                                                  ))),
                                    const SizedBox(width: 12),
                                    Expanded(
                                        child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                          Text(s.name,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16)),
                                          Text(s.category,
                                              style: const TextStyle(
                                                  color: Colors.black54)),
                                          Text('Rp ${s.price}',
                                              style: const TextStyle(
                                                  color: Color(0xFF9B5965),
                                                  fontWeight: FontWeight.bold)),
                                          Expanded(
                                              child: Text(s.description,
                                                  maxLines: 3,
                                                  overflow:
                                                      TextOverflow.ellipsis)),
                                          SwitchListTile(
                                              contentPadding: EdgeInsets.zero,
                                              dense: true,
                                              title: Text(s.isAvailable
                                                  ? 'Tersedia'
                                                  : 'Tidak tersedia'),
                                              value: s.isAvailable,
                                              onChanged: (v) => _toggle(s, v)),
                                          Wrap(spacing: 4, children: [
                                            TextButton.icon(
                                                onPressed: () =>
                                                    _openForm(service: s),
                                                icon: const Icon(
                                                    Icons.edit_outlined,
                                                    size: 18),
                                                label: const Text('Edit')),
                                            TextButton.icon(
                                                onPressed: () => _delete(s),
                                                icon: const Icon(
                                                    Icons.delete_outline,
                                                    size: 18),
                                                label: const Text('Hapus')),
                                          ]),
                                        ])),
                                  ])));
                        });
                  });
                },
              ),
      );
}
