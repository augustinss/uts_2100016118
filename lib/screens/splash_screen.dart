import 'dart:async';
import 'package:uts/services/auth_service.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AuthService _auth = AuthService();

  @override
  void initState() {
    super.initState();
    _goNext();
  }

  void _goNext() async {
    // short splash effect
    await Future.delayed(const Duration(milliseconds: 800));
    final user = _auth.currentUser;
    if (user != null) {
      Navigator.pushReplacementNamed(context, '/notes');
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: const [
          Icon(Icons.note_alt_rounded, size: 80, color: Colors.teal),
          SizedBox(height: 12),
          Text('Catatanku', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold)),
        ]),
      ),
    );
  }
}
