import 'package:flutter/material.dart';
import 'package:sadaqo_app/services/auth_storage.dart';

class AuthGuard extends StatelessWidget {
  final Widget child;
  const AuthGuard({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: AuthStorage.isLoggedIn(),
      builder: (context, snap) {
        // loading
        if (snap.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final ok = snap.data == true;

        // not logged in -> go home
        if (!ok) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            Navigator.pushNamedAndRemoveUntil(context, '/', (_) => false);
          });
          return const Scaffold(body: SizedBox.shrink());
        }

        // logged in -> allow
        return child;
      },
    );
  }
}
