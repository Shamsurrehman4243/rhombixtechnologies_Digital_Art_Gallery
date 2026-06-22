import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/theme_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          children: [
            CircleAvatar(
              radius: 80,
              backgroundColor: Colors.deepPurple.shade100,
              child: const Icon(
                Icons.person,
                size: 70,
                color: Colors.deepPurple,
              ),
            ),

            const SizedBox(height: 24),

            Text(
              "No Name",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Text(
              user?.email ?? "Guest User",
              style: const TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 15),

            const Chip(label: Text("buyer")),

            const SizedBox(height: 35),

            // SETTINGS
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),

              child: ListTile(
                leading: const Icon(Icons.settings, color: Colors.deepPurple),

                title: const Text("Settings"),

                trailing: const Icon(Icons.arrow_forward_ios),

                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Settings coming soon")),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // DARK MODE
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),

              child: SwitchListTile(
                title: const Text("Dark Mode"),

                secondary: const Icon(
                  Icons.dark_mode,
                  color: Colors.deepPurple,
                ),

                value: ref.watch(themeProvider),

                onChanged: (v) {
                  ref.read(themeProvider.notifier).state = v;
                },
              ),
            ),

            const SizedBox(height: 30),

            // LOGOUT
            SizedBox(
              width: double.infinity,

              child: ElevatedButton.icon(
                icon: const Icon(Icons.logout),

                label: const Text("Logout"),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),

                onPressed: () async {
                  await FirebaseAuth.instance.signOut();

                  if (!context.mounted) return;

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(const SnackBar(content: Text("Logged out")));
                },
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
