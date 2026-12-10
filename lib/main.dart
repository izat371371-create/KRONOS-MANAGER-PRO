

import 'package:flutter/material.dart';

void main() {
  runApp(const KronosManagerPro());
}

class KronosManagerPro extends StatelessWidget {
  const KronosManagerPro({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KRONOS MANAGER PRO',
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KRONOS MANAGER PRO'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.piano, size: 85),
            const SizedBox(height: 20),
            const Text(
              'KRONOS MANAGER PRO',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Open Set'),
            ),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Create New Set'),
            ),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Merge Sounds'),
            ),
          ],
        ),
      ),
    );
  }
}
