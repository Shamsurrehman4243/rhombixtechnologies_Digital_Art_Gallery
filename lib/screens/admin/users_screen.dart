import 'package:flutter/material.dart';

class UsersScreen extends StatelessWidget {
  const UsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Users")),

      body: ListView.builder(
        itemCount: 10,

        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.person),

            title: Text("User $index"),

            trailing: IconButton(
              icon: const Icon(Icons.verified),

              onPressed: () {},
            ),
          );
        },
      ),
    );
  }
}
