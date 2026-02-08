import 'package:flutter/material.dart';

class AppBottomNav extends StatelessWidget {
  final int currentIndex;

  const AppBottomNav({super.key, required this.currentIndex});

  static const brandGreen = Color(0xFF2E7D32);

  void _go(BuildContext context, int i) {
    if (i == currentIndex) return;

    // Map tab index -> route
    final routes = <int, String>{
      0: '/',          // Home (Welcome)
      1: '/dashboard', // Dashboard
      2: '/donate',    // Donate
      3: '/profile',   // Profile
    };

    final r = routes[i];
    if (r == null) return;

    // Replace current screen so back button doesn't stack endlessly
    Navigator.pushReplacementNamed(context, r);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.only(top: 8, bottom: 10),
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.92),
          border: Border(top: BorderSide(color: Colors.black.withOpacity(0.06))),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _NavItem(
              label: 'Home',
              icon: Icons.home_rounded,
              selected: currentIndex == 0,
              onTap: () => _go(context, 0),
            ),
            _NavItem(
              label: 'Dashboard',
              icon: Icons.grid_view_rounded,
              selected: currentIndex == 1,
              onTap: () => _go(context, 1),
            ),
            _NavItem(
              label: 'Donate',
              icon: Icons.volunteer_activism_rounded,
              selected: currentIndex == 2,
              onTap: () => _go(context, 2),
            ),
            _NavItem(
              label: 'Profile',
              icon: Icons.person_rounded,
              selected: currentIndex == 3,
              onTap: () => _go(context, 3),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  static const brandGreen = Color(0xFF2E7D32);

  @override
  Widget build(BuildContext context) {
    final active = brandGreen;
    final inactive = Colors.black.withOpacity(0.55);

    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: SizedBox(
        width: 78,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              curve: Curves.easeOut,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: selected ? active.withOpacity(0.14) : Colors.transparent,
                borderRadius: BorderRadius.circular(18),
                boxShadow: selected
                    ? [
                        BoxShadow(
                          color: active.withOpacity(0.18),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        )
                      ]
                    : [],
              ),
              child: AnimatedScale(
                scale: selected ? 1.08 : 1.0,
                duration: const Duration(milliseconds: 220),
                curve: Curves.easeOut,
                child: Icon(
                  icon,
                  size: 24,
                  color: selected ? active : inactive,
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? active : inactive,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
