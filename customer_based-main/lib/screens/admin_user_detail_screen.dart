import 'package:flutter/material.dart';

class AdminUserDetailScreen extends StatelessWidget {
  final String userId;
  final Map<String, dynamic> data;
  const AdminUserDetailScreen({super.key, required this.userId, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Detail')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: ListView(
          children: data.entries.map((entry) {
            return ListTile(
              title: Text(entry.key),
              subtitle: Text(entry.value.toString()),
            );
          }).toList(),
        ),
      ),
    );
  }
}