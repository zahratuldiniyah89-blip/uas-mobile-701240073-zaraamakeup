import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../widgets/service_card.dart';
import 'checkout_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang Booking')),
      body: cart.items.isEmpty
          ? const Center(child: Text('Keranjang masih kosong.'))
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...cart.items.map(
                  (line) => Card(
                    color: Colors.white,
                    child: ListTile(
                      leading: IconButton(
                        onPressed: () => cart.remove(line.service.id),
                        icon: const Icon(Icons.delete_outline),
                      ),
                      title: Text(
                        line.service.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      subtitle: Text(
                        '${rupiah(line.service.price)} x ${line.quantity}\nSubtotal: ${rupiah(line.subtotal)}',
                      ),
                      isThreeLine: true,
                      trailing: SizedBox(
                        width: 112,
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              onPressed: () => cart.decrease(line.service.id),
                              icon: const Icon(Icons.remove_circle_outline),
                            ),
                            Text('${line.quantity}'),
                            IconButton(
                              onPressed: () => cart.increase(line.service.id),
                              icon: const Icon(Icons.add_circle_outline),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Total: ${rupiah(cart.total)}',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CheckoutScreen()),
                  ),
                  child: const Text('Lanjutkan Booking'),
                ),
              ],
            ),
    );
  }
}
