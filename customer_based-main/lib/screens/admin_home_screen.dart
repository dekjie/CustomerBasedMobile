import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'admin_service_list_screen.dart';
import 'admin_user_management_screen.dart';
import 'admin_chat_list_screen.dart';
import 'login_screen.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Home'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (_) => const LoginScreen()),
                  (route) => false,
                );
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _adminWidget(
              context,
              icon: Icons.build,
              label: 'Service List',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AdminServiceListScreen()),
                );
              },
            ),
            const SizedBox(height: 24),
            _adminWidget(
              context,
              icon: Icons.people,
              label: 'User Management',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AdminUserManagementScreen()),
                );
              },
            ),
            const SizedBox(height: 24),
            _adminWidget(
              context,
              icon: Icons.chat,
              label: 'Chat',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AdminChatListScreen()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _adminWidget(BuildContext context, {required IconData icon, required String label, required VoidCallback onTap}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, size: 36),
        title: Text(label, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        onTap: onTap,
      ),
    );
  }
}