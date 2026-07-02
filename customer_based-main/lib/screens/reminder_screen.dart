import 'package:flutter/material.dart';

class ReminderScreen extends StatelessWidget {
  const ReminderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reminders = [
      'Oil Change due in 3 days',
      'Brake Inspection next week',
      'Tire rotation scheduled tomorrow'
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Reminders')),
      body: ListView.builder(
        itemCount: reminders.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.notifications_active),
            title: Text(reminders[index]),
          );
        },
      ),
    );
  }
}