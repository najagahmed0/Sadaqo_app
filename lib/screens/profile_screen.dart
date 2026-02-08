import 'package:flutter/material.dart';
import 'package:sadaqo_app/widgets/app_bottom_nav.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      bottomNavigationBar: AppBottomNav(currentIndex: 3),
      body: const Center(child: Text('Profile screen')),
    );
  }
}
