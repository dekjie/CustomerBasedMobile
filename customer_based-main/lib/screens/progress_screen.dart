import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'chat_screen.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Service Progress'),
        // In the AppBar section, remove these lines:
        actions: [
          IconButton(
            icon: const Icon(Icons.chat),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ChatScreen()),
            ),
          ),
        ],
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('service_progress')
            .doc('current_service')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final data = snapshot.data?.data() as Map<String, dynamic>? ?? {};
          final List<Map<String, dynamic>> stages = [
            {
              'name': 'Received',
              'isCompleted': data['received'] == true,
              'icon': Icons.check_circle_outline,
              'criteria': 'Vehicle physically present at service center',
            },
            {
              'name': 'In Inspection',
              'isCompleted': data['inspection'] == true,
              'icon': Icons.search,
              'criteria': 'Initial diagnosis completed',
            },
            {
              'name': 'Parts Awaiting',
              'isCompleted': data['parts_awaiting'] == true,
              'icon': Icons.pending_actions,
              'criteria': 'Required parts identified and ordered',
            },
            {
              'name': 'In Repair',
              'isCompleted': data['in_repair'] == true,
              'icon': Icons.build,
              'criteria': 'Active repair work in progress',
            },
            {
              'name': 'Ready for Collection',
              'isCompleted': data['ready_for_collection'] == true,
              'icon': Icons.directions_car,
              'criteria': 'Service completed and quality checked',
            },
          ];

          return ListView.builder(
            itemCount: stages.length,
            itemBuilder: (context, index) {
              final stage = stages[index];
              final previousCompleted = index == 0 ? true : stages[index - 1]['isCompleted'] as bool;

              return ListTile(
                leading: Icon(
                  stage['icon'] as IconData,
                  color: stage['isCompleted'] ? Colors.green : Colors.grey,
                ),
                title: Text(stage['name'] as String),
                subtitle: Text(stage['criteria'] as String),
                trailing: stage['isCompleted']
                    ? const Icon(Icons.check_circle, color: Colors.green)
                    : previousCompleted
                        ? const Icon(Icons.hourglass_empty)
                        : const Icon(Icons.block, color: Colors.red),
                enabled: previousCompleted,
              );
            },
          );
        },
      ),
    );
  }
}