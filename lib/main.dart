import 'firebase_options.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'providers/cart_provider.dart';
import 'screens/auth_gate.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Firebase options dibuat melalui FlutterFire CLI. Jika belum dikonfigurasi,
  // aplikasi tetap bisa dibuka dalam mode demo lokal agar UI dapat diuji.
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    debugPrint('Firebase belum dikonfigurasi: $e');
  }
  runApp(
    ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: const ZaraaMakeupApp(),
    ),
  );
}

class ZaraaMakeupApp extends StatelessWidget {
  const ZaraaMakeupApp({super.key});

  @override
  Widget build(BuildContext context) {
    const rose = Color(0xFFAD4E6E);
    return MaterialApp(
      title: 'ZARAA MAKEUP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFFCE4EC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: rose,
          primary: rose,
          secondary: const Color(0xFFC99A91),
          surface: const Color(0xFFFCE4EC),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFFCE4EC),
          foregroundColor: Color(0xFF33272A),
          elevation: 0,
          centerTitle: false,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFEADBD8)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFEADBD8)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: rose, width: 1.5),
          ),
        ),
      ),
      home: const AuthGate(),
    );
  }
}
