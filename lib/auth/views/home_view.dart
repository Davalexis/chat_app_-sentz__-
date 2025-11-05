import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sentz__/auth/controller/auth_controller.dart';

/// The screen that is displayed when the user is authenticated.
///
/// This screen displays the user's profile information and a "Sign Out" button.
class HomeView extends ConsumerWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch the authControllerProvider to get the current user's data.
    final user = ref.watch(authControllerProvider).value;

    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Display the user's profile picture, if available.
            if (user?.photoUrl != null)
              CircleAvatar(
                backgroundImage: NetworkImage(user!.photoUrl!),
                radius: 70,
              ),
            const SizedBox(height: 50),
            // Display the user's display name and email.
            Text('Welcome, ${user?.displayName ?? 'User'}!'),
            Text('Email: ${user?.email ?? 'N/A'}'),
            const SizedBox(height: 50),
            // The "Sign Out" button triggers the signOut method in the AuthController.
            ElevatedButton(
              onPressed: () => ref.read(authControllerProvider.notifier).signOut(),
              child: const Text('Sign Out'),
            ),
          ],
        ),
      ),
    );
  }
}
