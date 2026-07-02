import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'admin_service_detail_screen.dart';

class AdminServiceListScreen extends StatelessWidget {
  const AdminServiceListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('All Ongoing Services')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('service_progress').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          if (snapshot.data!.docs.isEmpty) return const Center(child: Text('No ongoing services.'));
          return ListView(
            children: snapshot.data!.docs.map((doc) {
              final data = doc.data() as Map<String, dynamic>;
              return ListTile(
                title: Text(data['serviceName'] ?? 'Service'),
                subtitle: Text('Status: ${data['status'] ?? 'Unknown'}'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AdminServiceDetailScreen(serviceId: doc.id, data: data),
                    ),
                  );
                },
              );
            }).toList(),
          );
        },
      ),
    );
  }
}