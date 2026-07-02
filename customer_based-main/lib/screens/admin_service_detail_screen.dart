import 'package:flutter/material.dart';

class AdminServiceDetailScreen extends StatelessWidget {
  final String serviceId;
  final Map<String, dynamic> data;
  const AdminServiceDetailScreen({super.key, required this.serviceId, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Service Detail')),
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