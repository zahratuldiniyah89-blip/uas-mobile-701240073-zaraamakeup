import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import 'history_screen.dart';
import 'home_screen.dart';
import 'login_screen.dart';

const _loading = Scaffold(body: Center(child: CircularProgressIndicator()));

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});
  @override
  Widget build(BuildContext context) {
    if (Firebase.apps.isEmpty) {
      return const Scaffold(
          body: Center(
              child: Text('Firebase belum dikonfigurasi. Baca PANDUAN.md')));
    }
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, s) {
        if (s.connectionState == ConnectionState.waiting) return _loading;
        final user = s.data;
        if (user == null) return const LoginScreen();
        return RoleGate(key: ValueKey(user.uid), uid: user.uid);
      },
    );
  }
}

class RoleGate extends StatefulWidget {
  final String uid;
  const RoleGate({super.key, required this.uid});
  @override
  State<RoleGate> createState() => _RoleGateState();
}

class _RoleGateState extends State<RoleGate> {
  late final Future<bool> _admin;
  @override
  void initState() {
    super.initState();
    _admin = FirebaseFirestore.instance
        .doc('admins/${widget.uid}')
        .get()
        .then((d) => d.exists)
        .catchError((_) => false);
    WidgetsBinding.instance.addPostFrameCallback(
        (_) => context.read<CartProvider>().load(widget.uid));
  }

  @override
  Widget build(BuildContext context) => FutureBuilder<bool>(
        future: _admin,
        builder: (_, s) {
          if (!s.hasData) return _loading;
          return s.data!
              ? const HistoryScreen(admin: true)
              : const HomeScreen();
        },
      );
}
