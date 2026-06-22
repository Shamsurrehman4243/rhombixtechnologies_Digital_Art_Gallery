import "package:flutter/material.dart";
import "package:flutter_riverpod/flutter_riverpod.dart";

import "../../providers/auth_provider.dart";

import "../home/home_screen.dart";

import "login_screen.dart";

class AuthGate extends ConsumerWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authStateProvider);

    return auth.when(
      data: (user) {
        debugPrint("USER = ${user?.email}");

        if (user == null) {
          return const LoginScreen();
        }

        return const HomeScreen();
      },

      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),

      error: (error, stack) {
        return const LoginScreen();
      },
    );
  }
}
