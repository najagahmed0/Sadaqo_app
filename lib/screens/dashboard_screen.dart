import 'package:flutter/material.dart';
import 'package:sadaqo_app/widgets/app_bottom_nav.dart';
import 'package:sadaqo_app/services/auth_storage.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isTablet = size.width >= 600;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),

        // ✅ Logout only appears if user is logged in
        actions: [
          FutureBuilder<bool>(
            future: AuthStorage.isLoggedIn(),
            builder: (context, snap) {
              if (snap.data != true) return const SizedBox.shrink();

              return TextButton(
                onPressed: () async {
                  await AuthStorage.logout();
                  if (context.mounted) {
                    Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
                  }
                },
                child: const Text('Logout'),
              );
            },
          ),
        ],
      ),

      // ✅ Bottom nav
      bottomNavigationBar: AppBottomNav(currentIndex: 1),

      body: ListView(
        padding: EdgeInsets.all(isTablet ? 22 : 16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(
                'assets/images/dashboard.png',
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 16),

          Text(
            'Welcome 👋',
            style: Theme.of(context)
                .textTheme
                .headlineSmall
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 8),

          Text(
            'You are logged in.',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),

          _DashboardCard(
            title: 'Donate',
            subtitle: 'Send help to people in need',
            imagePath: 'assets/images/donate.png',
            onTap: () => Navigator.pushNamed(context, '/donate'),
          ),
          const SizedBox(height: 12),

          _DashboardCard(
            title: 'Profile',
            subtitle: 'Manage your account details',
            imagePath: 'assets/images/profile.png',
            onTap: () => Navigator.pushNamed(context, '/profile'),
          ),

          // ✅ space so last card isn't hidden behind bottom nav
          const SizedBox(height: 90),
        ],
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String imagePath;
  final VoidCallback onTap;

  const _DashboardCard({
    required this.title,
    required this.subtitle,
    required this.imagePath,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 18,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(16),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: SizedBox(
            height: 110,
            child: Row(
              children: [
                SizedBox(
                  width: 120,
                  height: double.infinity,
                  child: Image.asset(imagePath, fit: BoxFit.cover),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          subtitle,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
