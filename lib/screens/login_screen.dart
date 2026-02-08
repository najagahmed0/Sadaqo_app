import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:sadaqo_app/services/api_service.dart';
import 'package:sadaqo_app/widgets/soft_stars.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Brand accent (same as Welcome)
  static const Color brandAccent = Color(0xFFF98F1F);

  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final storage = const FlutterSecureStorage();

  bool _loading = false;
  bool _obscure = true;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    super.dispose();
  }

  String? _validateEmail(String? v) {
    final value = (v ?? '').trim();
    if (value.isEmpty) return 'Email is required';
    final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!emailRegex.hasMatch(value)) return 'Enter a valid email address';
    return null;
  }

  String? _validatePassword(String? v) {
    final value = v ?? '';
    if (value.isEmpty) return 'Password is required';
    if (value.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    final result = await ApiService.login(
      email: _emailCtrl.text.trim(),
      password: _passCtrl.text,
    );

    if (!mounted) return;

    setState(() => _loading = false);

    if (result.ok) {
      // Save token
      await storage.write(key: 'access_token', value: result.data);

      if (!mounted) return;
      Navigator.pushReplacementNamed(context, '/dashboard');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.error ?? 'Login failed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final size = MediaQuery.sizeOf(context);
    final isTablet = size.width >= 600;

    // Hero height (same vibe as Welcome)
    final heroH = size.height * (isTablet ? 0.42 : 0.36);

    return Scaffold(
      // ✅ No bottom nav on Login
      body: Stack(
        children: [
          // =========================
          // FULL BACKGROUND IMAGE
          // =========================
          Positioned.fill(
            child: Image.asset(
              'assets/images/welcome1.png',
              fit: BoxFit.cover,
            ),
          ),

          // Soft global veil (keeps it calm)
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(0.10),
                    Colors.white.withOpacity(0.04),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // =========================
          // HERO (TOP) - logo area
          // =========================
          SizedBox(
            height: heroH,
            width: double.infinity,
            child: Stack(
              fit: StackFit.expand,
              children: [
                // A light brand-matched gradient behind your logo image
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFFF6FAFF),
                        Color(0xFFFFFBF6),
                        Color(0xFFFFFFFF),
                      ],
                    ),
                  ),
                ),

                // ✅ Your existing image that contains the Horn of Charity logo/text
                // IMPORTANT: contain avoids side bands and keeps it centered
                Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: EdgeInsets.only(top: MediaQuery.paddingOf(context).top + 14),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        maxWidth: isTablet ? 520 : 420,
                        maxHeight: heroH,
                      ),
                      child: Image.asset(
                        'assets/images/welcome.png',
                        fit: BoxFit.contain,
                        alignment: Alignment.topCenter,
                      ),
                    ),
                  ),
                ),

                // Very subtle fade overlay (premium, not harsh)
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.white.withOpacity(0.40),
                          Colors.white.withOpacity(0.10),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // =========================
          // BOTTOM CARD AREA (curve + stars + form)
          // =========================
          Align(
            alignment: Alignment.bottomCenter,
            child: ClipPath(
              clipper: _TopCurveClipper(),
              child: Container(
                width: double.infinity,
                height: size.height - (heroH - 78),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFFF773FF),
                      Color(0xFFF98F1F),
                    ],
                  ),
                ),
                child: Stack(
                  children: [
                    // Soft veil so form stays readable
                    Positioned.fill(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.white.withOpacity(0.55),
                              Colors.white.withOpacity(0.70),
                              Colors.white.withOpacity(0.88),
                            ],
                          ),
                        ),
                      ),
                    ),

                    // Stars (keep it subtle)
                    const SoftStars(count: 60, maxHeightFactor: 0.95),

                    // =========================
                    // CONTENT
                    // =========================
                    SafeArea(
                      top: false,
                      child: Center(
                        child: ConstrainedBox(
                          constraints: BoxConstraints(maxWidth: isTablet ? 480 : 360),
                          child: Padding(
                            padding: EdgeInsets.fromLTRB(
                              isTablet ? 32 : 22,
                              isTablet ? 34 : 34,
                              isTablet ? 32 : 22,
                              22,
                            ),
                            child: SingleChildScrollView(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  // Title
                                  Text(
                                    'Welcome back',
                                    style: theme.textTheme.headlineSmall?.copyWith(
                                      fontWeight: FontWeight.w800,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'Login to continue',
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: Colors.black.withOpacity(0.70),
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 18),

                                  // Form Card
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: BackdropFilter(
                                      filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                                      child: Container(
                                        padding: const EdgeInsets.all(16),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withOpacity(0.55),
                                          borderRadius: BorderRadius.circular(20),
                                          border: Border.all(
                                            color: Colors.white.withOpacity(0.50),
                                            width: 1,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(0.08),
                                              blurRadius: 24,
                                              offset: const Offset(0, 12),
                                            ),
                                          ],
                                        ),
                                        child: Form(
                                          key: _formKey,
                                          child: Column(
                                            children: [
                                              TextFormField(
                                                controller: _emailCtrl,
                                                keyboardType: TextInputType.emailAddress,
                                                autofillHints: const [AutofillHints.email],
                                                enabled: !_loading,
                                                validator: _validateEmail,
                                                decoration: InputDecoration(
                                                  labelText: 'Email',
                                                  border: OutlineInputBorder(
                                                    borderRadius: BorderRadius.circular(14),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(height: 12),
                                              TextFormField(
                                                controller: _passCtrl,
                                                obscureText: _obscure,
                                                autofillHints: const [AutofillHints.password],
                                                enabled: !_loading,
                                                validator: _validatePassword,
                                                decoration: InputDecoration(
                                                  labelText: 'Password',
                                                  border: OutlineInputBorder(
                                                    borderRadius: BorderRadius.circular(14),
                                                  ),
                                                  suffixIcon: IconButton(
                                                    onPressed: _loading
                                                        ? null
                                                        : () => setState(() => _obscure = !_obscure),
                                                    icon: Icon(
                                                      _obscure ? Icons.visibility : Icons.visibility_off,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(height: 16),

                                              // Login Button
                                              SizedBox(
                                                height: 52,
                                                width: double.infinity,
                                                child: ElevatedButton(
                                                  onPressed: _loading ? null : _submit,
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: brandAccent,
                                                    foregroundColor: Colors.white,
                                                    elevation: 0,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius: BorderRadius.circular(28),
                                                    ),
                                                  ),
                                                  child: _loading
                                                      ? const SizedBox(
                                                          width: 22,
                                                          height: 22,
                                                          child: CircularProgressIndicator(strokeWidth: 2),
                                                        )
                                                      : const Text('Login'),
                                                ),
                                              ),

                                              const SizedBox(height: 10),

                                              // Register link
                                              TextButton(
                                                onPressed: _loading
                                                    ? null
                                                    : () => Navigator.pushNamed(context, '/register'),
                                                child: Text(
                                                  'Create an account',
                                                  style: TextStyle(
                                                    color: Colors.black.withOpacity(0.75),
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),

                                  const SizedBox(height: 14),
                                  Text(
                                    'By continuing, you agree to our community guidelines.',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      color: Colors.black.withOpacity(0.60),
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

          // Back button (top-left) — feels native
          Positioned(
            top: MediaQuery.paddingOf(context).top + 8,
            left: 8,
            child: IconButton(
              icon: const Icon(Icons.arrow_back),
              color: Colors.black.withOpacity(0.65),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }
}

// Curved separator clipper (same as Welcome)
class _TopCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, 54);
    path.quadraticBezierTo(size.width / 2, 0, size.width, 54);
    path.lineTo(size.width, size.height);
    path.lineTo(0, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}
