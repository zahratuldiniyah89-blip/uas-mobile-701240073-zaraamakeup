import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/makeup_service.dart';
import '../providers/cart_provider.dart';
import '../widgets/service_card.dart';
import 'cart_screen.dart';

class ServiceDetailScreen extends StatelessWidget {
  final MakeupService service;
  const ServiceDetailScreen({super.key, required this.service});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Detail Layanan')),
    body: ListView(
      padding: const EdgeInsets.all(18),
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            height: 250,
            child: service.imageUrl.isEmpty
                ? Container(
                    color: const Color(0xFFF2E5E2),
                    child: const Icon(Icons.face_retouching_natural, size: 90),
                  )
                : (service.imageUrl.startsWith('http')
                      ? Image.network(
                          service.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const Center(
                            child: Icon(Icons.image_not_supported, size: 50),
                          ),
                        )
                      : Image.asset(
                          service.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => const Center(
                            child: Icon(Icons.image_not_supported, size: 50),
                          ),
                        )),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          service.name,
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          rupiah(service.price),
          style: const TextStyle(
            color: Color(0xFF9B5965),
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 18),
        const Text(
          'Deskripsi layanan',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17),
        ),
        const SizedBox(height: 8),
        Text(service.description, style: const TextStyle(height: 1.5)),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: () {
            context.read<CartProvider>().add(service);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Layanan ditambahkan ke keranjang.'),
              ),
            );
          },
          icon: const Icon(Icons.add_shopping_cart),
          label: const Text('Tambah ke Keranjang'),
        ),
        OutlinedButton(
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CartScreen()),
          ),
          child: const Text('Lihat Keranjang'),
        ),
      ],
    ),
  );
}
