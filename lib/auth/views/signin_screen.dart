import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentz__/auth/controller/auth_controller.dart';

/// The screen that is displayed when the user is not authenticated.
///
/// This screen displays a "Sign in with Google" button that allows the user to
/// initiate the authentication flow.
class SignInScreen extends ConsumerWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the authControllerProvider to get the current authentication state.
    final authState = ref.watch(authControllerProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Welcome to Sentz!'),
            const SizedBox(height: 20),
            // Use the `when` method to handle the different states of the authControllerProvider.
            authState.when(
              // If there is no user, show the "Sign in with Google" button.
              data: (user) {
                if (user == null) {
                  return ElevatedButton(
                    onPressed:
                        () =>
                            ref
                                .read(authControllerProvider.notifier)
                                .signInWithGoogle(),
                    child: const Text('Sign in with Google'),
                  );
                } else {
                  // If the user is already signed in, show a message.
                  return const Text('Already signed in!');
                }
              },
              // While the authentication state is loading, show a loading indicator.
              loading: () => const CircularProgressIndicator(),
              // If an error occurs, show an error message and a retry button.
              error:
                  (error, stack) => Column(
                    children: [
                      Text('Error: $error'),
                      const SizedBox(height: 20),
                      ElevatedButton(
                        onPressed:
                            () =>
                                ref
                                    .read(authControllerProvider.notifier)
                                    .retrySignIn(),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
