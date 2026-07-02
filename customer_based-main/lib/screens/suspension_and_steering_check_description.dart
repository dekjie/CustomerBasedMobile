import 'package:flutter/material.dart';
import 'booking_screen.dart';
import 'service_history_screen.dart';

class SuspensionAndSteeringCheckDescription extends StatefulWidget {
  const SuspensionAndSteeringCheckDescription({super.key});

  @override
  State<SuspensionAndSteeringCheckDescription> createState() => _SuspensionAndSteeringCheckDescription();
}

class _SuspensionAndSteeringCheckDescription extends State<SuspensionAndSteeringCheckDescription> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          centerTitle: true,
          title: const Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text(
              'Suspension and Steering\nCheck',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),



      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  'assets/images/suspension_and_steering_check_img.jpg',
                  width: double.infinity,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 20),

              // Description
              const Text(
                'Service Overview',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text(
                'Suspension and steering checks ensure your vehicle handles safely and rides comfortably. '
                    'During this service, our technicians inspect shocks, struts, ball joints, tie rods, and other critical components. '
                    'Any worn or damaged parts are identified early.',
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
              const SizedBox(height: 20),

              // Price & Duration
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Row(
                    children: [
                      Icon(Icons.attach_money, color: Colors.green),
                      SizedBox(width: 5),
                      Text(
                        'Price: RM100-RM200',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(Icons.access_time, color: Colors.blue),
                      SizedBox(width: 5),
                      Text(
                        'Duration: 40 mins',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),

              // Benefits
              const Text(
                'Benefits',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  BenefitItem(text: 'Improved vehicle stability and handling'),
                  BenefitItem(text: 'Early detection of worn or damaged suspension parts'),
                  BenefitItem(text: 'Enhanced ride comfort and safety'),
                  BenefitItem(text: 'Prevents costly repairs from neglected components'),
                ],
              ),

            ],
          ),
        ),
      ),

      // Booking button at bottom
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(blurRadius: 5, color: Colors.black12)],
        ),
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          ),
          icon: const Icon(Icons.calendar_today, color: Colors.white),
          label: const Text(
            'Book Now',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const BookingScreen(serviceID: 5)),
            );
          },
        ),
      ),
    );
  }
}

// Small widget for benefits list
class BenefitItem extends StatelessWidget {
  final String text;
  const BenefitItem({required this.text, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          const Icon(Icons.check_circle, color: Colors.green, size: 20),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }
}
