import 'package:flutter/material.dart';
import 'package:sadaqo_app/widgets/soft_stars.dart';
// import 'package:sadaqo_app/widgets/app_bottom_nav.dart'; // (recommended: hide on welcome)

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  static const Color brandAccent = Color(0xFFF98F1F);
  static const Color brandNavy = Color(0xFF0B2E4E);

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final isTablet = size.width >= 600;

    // ✅ Make top area look like Login screen (clean gradient behind logo)
    final heroH = size.height * (isTablet ? 0.28 : 0.32);

    return Scaffold(
      // ✅ UX best practice: hide bottom nav on Welcome (uncomment if you want it)
      // bottomNavigationBar: AppBottomNav(currentIndex: 0),

      body: Stack(
        children: [
          // =========================
          // 1) HERO AREA (MATCH LOGIN)
          // =========================
          SizedBox(
            height: heroH,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Same clean canvas style as Login
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFFFFFFFF),
                        Color(0xFFF8FBFF),
                      ],
                    ),
                  ),
                ),

                // Soft tint so it blends nicely into the curve area
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white.withOpacity(0.35),
                        Colors.white.withOpacity(0.12),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),

                // ✅ Logo image ONLY (no white container behind it)
                SafeArea(
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                      child: Image.asset(
                        'assets/images/welcome.png',
                        fit: BoxFit.contain,
                        height: isTablet ? 120 : 120,
                        alignment: Alignment.center,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // =========================
          // 2) BOTTOM AREA (CURVE)
          // =========================
          Align(
            alignment: Alignment.bottomCenter,
            child: ClipPath(
              clipper: _TopCurveClipper(),
              child: Container(
                width: double.infinity,
                height: size.height - (heroH - 60),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFFF773FF),
                      Color(0xFF998F1F),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    // Soft veil for readability
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.white.withOpacity(0.10),
                              Colors.white.withOpacity(0.30),
                              Colors.white.withOpacity(0.20),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SoftStars(count: 30, maxHeightFactor: 0.22),

                    SafeArea(
                      top: false,
                      child: Center(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: isTablet ? 480 : 340),
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(24, 60, 24, 20),
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Text(
                                    'Welcome',
                                    style: theme.textTheme.headlineMedium?.copyWith(
                                      fontWeight: FontWeight.w900,
                                      color: brandNavy,
                                      fontSize: isTablet ? 34 : 28,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 12),
                                  Text(
                                    'Please login or create an account to continue.',
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: Colors.black87,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 32),

                                  _primaryButton(
                                    label: 'Login',
                                    onPressed: () => Navigator.pushNamed(context, '/login'),
                                  ),
                                  const SizedBox(height: 14),
                                  _outlineButton(
                                    label: 'Register',
                                    onPressed: () => Navigator.pushNamed(context, '/register'),
                                  ),

                                  const SizedBox(height: 28),

                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      CircleIconButton(
                                        icon: Icons.location_on_outlined,
                                        label: "Locator",
                                        bg: brandNavy,
                                        onTap: () => Navigator.pushNamed(context, "/locator"),
                                      ),
                                      CircleIconButton(
                                        icon: Icons.fingerprint,
                                        label: "Biometric",
                                        bg: brandNavy,
                                        onTap: () => Navigator.pushNamed(context, "/biometric"),
                                      ),
                                      CircleIconButton(
                                        icon: Icons.help_outline,
                                        label: "Help",
                                        bg: brandNavy,
                                        onTap: () => Navigator.pushNamed(context, "/help"),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 28),
                                  Text(
                                    'By continuing, you agree to our community guidelines.',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: Colors.black54,
                                      fontSize: 10,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _primaryButton({required String label, required VoidCallback onPressed}) {
    return SizedBox(
      height: 54,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: brandAccent,
          foregroundColor: Colors.white,
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        ),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    );
  }

  Widget _outlineButton({required String label, required VoidCallback onPressed}) {
    return SizedBox(
      height: 54,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: brandAccent,
          side: BorderSide(color: brandAccent.withOpacity(0.6), width: 1.8),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        ),
        child: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      ),
    );
  }
}

class CircleIconButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color bg;
  final Color fg;

  const CircleIconButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
    this.bg = const Color(0xFF0B2E4E),
    this.fg = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bg,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                )
              ],
            ),
            child: Icon(icon, color: fg, size: 26),
          ),
          const SizedBox(height: 6),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Color(0xFF0B2E4E),
            ),
          ),
        ],
      ),
    );
  }
}

class _TopCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, 50);
    path.quadraticBezierTo(size.width / 2, 0, size.width, 50);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
