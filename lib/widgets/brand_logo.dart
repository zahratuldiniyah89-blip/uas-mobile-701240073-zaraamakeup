import 'package:material_ui/material_ui.dart';

const pinkBg = Color(0xFFFCE4EC);

class BrandLogo extends StatelessWidget {
  final double height;
  const BrandLogo({super.key, this.height = 90});
  @override
  Widget build(BuildContext context) => Center(
    // multiply: latar putih logo menjadi sama dengan warna tema
    child: Image.asset(
      'assets/images/zaraa_logo.webp',
      height: height,
      color: pinkBg,
      colorBlendMode: BlendMode.multiply,
    ),
  );
}
