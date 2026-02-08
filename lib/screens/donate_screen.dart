import 'package:flutter/material.dart';
import 'package:sadaqo_app/widgets/app_bottom_nav.dart';

class DonateScreen extends StatelessWidget {
  const DonateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Donate')),
      bottomNavigationBar: AppBottomNav(currentIndex: 2),
      body: const Center(child: Text('Donate screen')),
    );
  }
}
