import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/auth_service.dart';
import 'profile_screen.dart';
import 'progress_screen.dart';
import 'reminder_screen.dart';
import 'chat_screen.dart';
import 'booking_screen.dart';
import 'service_history_screen.dart';
import 'admin_home_screen.dart';
import 'oil_change_description.dart';
import 'tire_rotation_description.dart';
import 'brake_inspection_description.dart';
import 'battery_replacement_description.dart';
import 'suspension_and_steering_check_description.dart';
import 'air_and_cabin_filters.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AuthService _authService = AuthService();
  String? _username;
  final user = FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();
    _checkRoleAndLoad();
  }

  Future<void> _checkRoleAndLoad() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return;
    final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
    final role = doc.data()?['role'] ?? 'user';
    if (role == 'admin') {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const AdminHomeScreen()),
        );
      }
    } else {
      setState(() {
        _username = doc.data()?['username'];
      });
    }
  }

  Widget _buildBox(BuildContext context, IconData icon, String title, Color color, int index) {
    return GestureDetector(
      onTap: () {
        if (index == 1) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const OilChangeDescription()),
          );
        }
        if (index == 2) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const TireRotationDescription()),
          );
        }
        if (index == 3) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const BrakeInspectionDescription()),
          );
        }
        if (index == 4) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const BatteryReplacementDescription()),
          );
        }
        if (index == 5) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SuspensionAndSteeringCheckDescription()),
          );
        }
        if (index == 6) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AirAndCabinFilters()),
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: Colors.white),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }



  @override
  Widget build(BuildContext context) {
    final email = user?.email ?? 'User';
    final greetingName = _username?.isNotEmpty == true ? _username! : email;

    return Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          toolbarHeight: 100,
          automaticallyImplyLeading: false,
          titleSpacing: 0,
          leadingWidth: 180,
          leading: Padding(
            padding: const EdgeInsets.only(left: 12.0, right: 8.0),
            child: Row(
              children: <Widget>[
                // Profile icon (square with border)
                Container(
                  width: 50,
                  height: 50,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.white, width: 0),
                  ),
                  child: IconButton(
                    icon: const Icon(Icons.account_circle, size: 34, color: Colors.black),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const ProfileScreen()),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                // Welcome + name
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    const Text(
                      'Welcome',
                      style: TextStyle(fontSize: 17, color: Colors.black),
                    ),
                    Text(
                      _username ?? 'User',
                      style: const TextStyle(fontSize: 19.9, fontWeight: FontWeight.bold, color: Colors.black),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: <Widget>[
            // Notifications button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15.0),
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.black12, width: 1),
                ),
                child: IconButton(
                  icon: const Icon(Icons.notifications, size: 26, color: Colors.black),
                  tooltip: 'Notifications',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ReminderScreen()),
                    );
                  },
                ),
              ),
            ),
            // Chat button (new icon + lighter grey + spacing)
            Padding(
              padding: const EdgeInsets.only(right: 18.0),
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.black12, width: 1),
                ),
                child: IconButton(
                  icon: const Icon(Icons.forum, size: 26, color: Colors.black),
                  tooltip: 'Chat',
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ChatScreen()),
                    );
                  },
                ),
              ),
            ),
          ],
        ),


      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          padding: const EdgeInsets.only(top: 24), // extra top padding
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildBox(context, Icons.local_gas_station, "Oil Change", Colors.blue, 1),
            _buildBox(context, Icons.tire_repair, "Tire Rotation", Colors.green, 2),
            _buildBox(context, Icons.car_repair, "Brake Inspection", Colors.orange, 3),
            _buildBox(context, Icons.battery_charging_full, "Battery Replacement", Colors.purple, 4),
            _buildBox(context, Icons.miscellaneous_services, "Suspension and Steering check", Colors.red, 5),
            _buildBox(context, Icons.air, "Air and Cabin filter", Colors.cyan, 6)
          ],
        ),
      ),




      bottomNavigationBar: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          Padding(
            padding: const EdgeInsets.only(bottom: 13),
            child: SizedBox(
              height: 75,
              child: BottomNavigationBar(
                type: BottomNavigationBarType.fixed,
                elevation: 0,
                backgroundColor: Colors.white,
                currentIndex: 0,
                selectedItemColor: Colors.blue,
                unselectedItemColor: Colors.grey,
                iconSize: 35,
                selectedFontSize: 16,
                unselectedFontSize: 14,
                onTap: (index) {
                  if (index == 0) {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const HomeScreen()),
                    );
                  } else if (index == 1) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const BookingScreen()),
                    );
                  } else if (index == 2) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ServiceHistoryScreen()),
                    );
                  }
                },
                items: [
                  BottomNavigationBarItem(
                    icon: const Icon(Icons.build),
                    label: 'Services',
                  ),
                  const BottomNavigationBarItem(
                    icon: Icon(Icons.event_available),
                    label: 'Service Booking',
                  ),
                  BottomNavigationBarItem(
                    icon: const Icon(Icons.assignment),
                    label: 'My Order',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),




    );
  }

  Widget _buildBottomButton(
      BuildContext context, {
        required IconData icon,
        required String label,
        required VoidCallback onTap,
        EdgeInsetsGeometry padding = const EdgeInsets.symmetric(horizontal: 6.0),
      }) {
    return Expanded(
      child: Padding(
        padding: padding,
        child: GestureDetector(
          onTap: onTap,
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: SizedBox(
              height: 80,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: 50),
                  const SizedBox(height: 6),
                  Text(label, style: const TextStyle(fontSize: 14)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

}