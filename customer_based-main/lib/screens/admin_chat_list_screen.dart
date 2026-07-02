import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'admin_chat_detail_screen.dart';

class AdminChatListScreen extends StatelessWidget {
  const AdminChatListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('All Opened Chats')),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('chats').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) return const Center(child: CircularProgressIndicator());
          if (snapshot.data!.docs.isEmpty) return const Center(child: Text('No chats found.'));

          // Group messages by userId
          final Map<String, Map<String, dynamic>> latestMessageByUser = {};
          for (var doc in snapshot.data!.docs) {
            final data = doc.data() as Map<String, dynamic>;
            final userId = data['userId'] ?? data['senderId'];
            if (!latestMessageByUser.containsKey(userId) ||
                (data['timestamp'] as Timestamp).compareTo(latestMessageByUser[userId]!['timestamp']) > 0) {
              latestMessageByUser[userId] = {...data, 'userId': userId};
            }
          }

          return ListView(
            children: latestMessageByUser.entries.map((entry) {
              final userId = entry.key;
              final data = entry.value;
              return ListTile(
                title: Text('User: $userId'),
                subtitle: Text(data['message'] ?? ''),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AdminChatDetailScreen(
                        chatId: userId,
                        data: {'senderId': userId}, // Pass userId as senderId for detail screen
                      ),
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