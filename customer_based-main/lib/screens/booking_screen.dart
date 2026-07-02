import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:table_calendar/table_calendar.dart';

class BookingScreen extends StatefulWidget {
  final int? serviceID;

  const BookingScreen({super.key, this.serviceID});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  List<Map<String, dynamic>> _services = [
    {'name': 'Oil \nChange', 'icon': Icons.oil_barrel},
    {'name': 'Tire \nRotation', 'icon': Icons.cached},
    {'name': 'Brake \nInspection', 'icon': Icons.build},
    {'name': 'Battery Replacement', 'icon': Icons.battery_charging_full},
    {'name': 'Suspension and Steering check', 'icon': Icons.settings},
    {'name': 'Air and Cabin filter', 'icon': Icons.air},
  ];

  @override
  @override
  void initState() {
    super.initState();

    if (widget.serviceID != null &&
        widget.serviceID! > 0 &&
        widget.serviceID! <= _services.length) {
      _selectedService = _services[widget.serviceID! - 1];

      // Move the selected service map to the front
      final selectedMap = _services.removeAt(widget.serviceID! - 1);
      _services.insert(0, selectedMap);
    }
  }

  Map<String, dynamic>? _selectedService;
  DateTime? _selectedDate;
  String? _selectedTime;
  bool _isLoading = false;
  String? _message;

  final List<String> _times = [
    '12:00 PM',
    '1:00 PM',
    '2:00 PM',
    '3:00 PM',
    '4:00 PM',
    '5:00 PM',
    '6:00 PM',
    '7:00 PM',
  ];

  DateTime get _firstDay => DateTime.now();
  DateTime get _lastDay => DateTime.now().add(const Duration(days: 13));

  bool _isWeekend(DateTime day) => day.weekday == DateTime.saturday || day.weekday == DateTime.sunday;

  Future<void> _bookService() async {
    if (_selectedService == null) {
      setState(() => _message = 'Please select a service.');
      return;
    }
    if (_selectedDate == null) {
      setState(() => _message = 'Please select a date.');
      return;
    }
    if (_selectedTime == null) {
      setState(() => _message = 'Please select a time.');
      return;
    }
    setState(() {
      _isLoading = true;
      _message = null;
    });
    try {
      final user = FirebaseAuth.instance.currentUser;
      await FirebaseFirestore.instance.collection('bookings').add({
        'userId': user?.uid,
        'service': _selectedService,
        'date': Timestamp.fromDate(_selectedDate!), 
        'time': _selectedTime,
        'timestamp': Timestamp.now(),
      });
      setState(() {
        _message = 'Service booked successfully!';
      });
    } catch (e) {
      setState(() {
        _message = 'Failed to book service.';
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black), // Back button color
        title: const Text(
          'Book a Service',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold, // Makes text bold
            fontSize: 20,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Text('Select a service:', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 16),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(_services.length, (index) {
                    final serviceMap = _services[index];
                    final serviceName = serviceMap['name'] as String;
                    final iconData = serviceMap['icon'] as IconData;
                    final isSelected = _selectedService == serviceMap;


                    return GestureDetector(
                      onTap: () {
                        final originalIndex = [
                          'Oil \nChange',
                          'Tire \nRotation',
                          'Brake \nInspection',
                          'Battery Replacement',
                          'Suspension and Steering check',
                          'Air and Cabin filter',
                        ].indexOf(serviceMap['name']);

                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => BookingScreen(serviceID: originalIndex + 1),
                          ),
                        );
                      },
                      child: AnimatedOpacity(
                        duration: const Duration(milliseconds: 300),
                        opacity: isSelected ? 1.0 : 0.4,
                        child: Container(
                          width: 150,
                          margin: const EdgeInsets.only(right: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected ? Colors.blue : Colors.grey.shade300,
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black12,
                                blurRadius: 4,
                                offset: const Offset(2, 2),
                              ),
                            ],
                          ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  iconData,
                                  size: 40,
                                  color: isSelected ? Colors.blue : Colors.grey,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  serviceName,
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: isSelected ? Colors.black : Colors.grey,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Checkbox(
                                  value: isSelected,
                                  onChanged: (_) {
                                    final originalIndex = [
                                      'Oil \nChange',
                                      'Tire \nRotation',
                                      'Brake \nInspection',
                                      'Battery Replacement',
                                      'Suspension and Steering check',
                                      'Air and Cabin filter',
                                    ].indexOf(serviceMap['name']);

                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => BookingScreen(serviceID: originalIndex + 1),
                                      ),
                                    );
                                  },
                                  activeColor: Colors.blue,
                                ),
                              ],
                            ),
                        ),
                      ),
                    );
                  }),
                ),
              ),

              const SizedBox(height: 24),
              const Text('Select a date:', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 8),
              TableCalendar(
                firstDay: _firstDay,
                lastDay: _lastDay,
                focusedDay: _selectedDate ?? _firstDay,
                selectedDayPredicate: (day) => _selectedDate != null && isSameDay(day, _selectedDate),
                onDaySelected: (selectedDay, focusedDay) {
                  if (!_isWeekend(selectedDay)) {
                    setState(() {
                      _selectedDate = selectedDay;
                    });
                  }
                },
                enabledDayPredicate: (day) => !_isWeekend(day),
                calendarFormat: CalendarFormat.week,
                headerStyle: const HeaderStyle(formatButtonVisible: false, titleCentered: true),
              ),
              const SizedBox(height: 24),
              if (_selectedDate != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Select a time:', style: TextStyle(fontSize: 18)),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: _times.map((time) {
                        final isSelected = _selectedTime == time;
                        return ChoiceChip(
                          label: Text(time),
                          selected: isSelected,
                          onSelected: (_) {
                            setState(() {
                              _selectedTime = time;
                            });
                          },
                        );
                      }).toList(),
                    ),
                  ],
                ),
              const SizedBox(height: 24),
              if (_message != null)
                Text(
                  _message!,
                  style: TextStyle(
                    color: _message == 'Service booked successfully!' ? Colors.green : Colors.red,
                  ),
                ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _isLoading ? null : _bookService,
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text('Confirm Booking'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}