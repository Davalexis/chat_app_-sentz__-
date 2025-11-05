import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentz__/auth/controller/auth_controller.dart';
import 'package:sentz__/auth/views/home_view.dart';
import 'package:sentz__/auth/views/signin_screen.dart';

/// A widget that acts as a gatekeeper for the authentication flow.
///
/// This widget watches the [authStateProvider] to determine if a user is
/// signed in or not. If the user is signed in, it displays the [HomeView].
/// Otherwise, it displays the [SignInScreen].
class AuthWrapper extends ConsumerWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the authStateProvider to get the current authentication state.
    final authState = ref.watch(authStateProvider);

    // Use the `when` method to handle the different states of the authStateProvider.
    return authState.when(
      // If the user is authenticated, show the HomeView.
      data: (user) {
        if (user != null) {
          return const HomeView();
        } else {
          // If the user is not authenticated, show the SignInScreen.
          return const SignInScreen();
        }
      },
      // While the authentication state is loading, show a loading indicator.
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      // If an error occurs, show an error message.
      error: (error, stack) => Scaffold(
        body: Center(child: Text('Error: $error')),
      ),
    );
  }
}
