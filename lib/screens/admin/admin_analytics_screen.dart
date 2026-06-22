import 'package:flutter/material.dart';

class AdminAnalyticsScreen extends StatelessWidget {
  const AdminAnalyticsScreen({super.key});

  Widget box(String title) {
    return Card(child: Center(child: Text(title)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Admin Analytics")),

      body: GridView.count(
        crossAxisCount: 2,

        children: [box("Revenue"), box("Orders"), box("Users"), box("Artists")],
      ),
    );
  }
}
