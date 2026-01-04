import 'package:flutter/material.dart';

import 'home.dart';
import 'local_storage.dart';
import 'login_screen.dart';

void main() => runApp(const SmartPlanner());

class SmartPlanner extends StatelessWidget {
  const SmartPlanner({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Smart Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const Boot(),
    );
  }
}

class Boot extends StatefulWidget {
  const Boot({super.key});

  @override
  State<Boot> createState() => _BootState();
}

class _BootState extends State<Boot> {
  Future<int?> _load() => LocalStorage.getUserId();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<int?>(
      future: _load(),
      builder: (context, snap) {
        if (snap.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        final uid = snap.data;
        if (uid == null) return const LoginScreen();
        return HomePage(userId: uid);
      },
    );
  }
}
