import 'package:material_ui/material_ui.dart';
import 'package:intl/intl.dart';

import '../models/makeup_service.dart';

String rupiah(int value) => NumberFormat.currency(
  locale: 'id_ID',
  symbol: 'Rp ',
  decimalDigits: 0,
).format(value);

class ServiceCard extends StatelessWidget {
  final MakeupService service;
  final VoidCallback onTap;
  const ServiceCard({super.key, required this.service, required this.onTap});

  Widget _imageFallback() => Container(
    color: const Color(0xFFF2E5E2),
    child: const Center(child: Icon(Icons.face_retouching_natural, size: 48)),
  );

  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    elevation: 1,
    color: Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    child: InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: service.imageUrl.isEmpty
                ? Container(
                    color: const Color(0xFFF2E5E2),
                    child: const Center(
                      child: Icon(
                        Icons.face_retouching_natural,
                        size: 52,
                        color: Color(0xFF9B5965),
                      ),
                    ),
                  )
                : (service.imageUrl.startsWith('http')
                      ? Image.network(
                          service.imageUrl,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (_, __, ___) => _imageFallback(),
                        )
                      : Image.asset(
                          service.imageUrl,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (_, __, ___) => _imageFallback(),
                        )),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  service.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 5),
                Text(
                  rupiah(service.price),
                  style: const TextStyle(
                    color: Color(0xFF9B5965),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  service.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
