import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class AppointmentBookingScreen extends StatelessWidget {
  const AppointmentBookingScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Appointment'),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: 4,
        itemBuilder: (context, index) {
          final specializations = ['Cardiologist', 'Neurologist', 'General Physician', 'Pediatrician'];
          return Card(
            margin: const EdgeInsets.only(bottom: 16.0),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        radius: 30,
                        backgroundColor: AppColors.backgroundLightBlue,
                        child: Icon(Icons.person, size: 40, color: AppColors.primary),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Dr. Smith ${index + 1}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            Text(specializations[index], style: TextStyle(color: AppColors.textSecondary)),
                            const SizedBox(height: 4),
                            const Row(
                              children: [
                                Icon(Icons.star, color: Colors.orange, size: 16),
                                Text(' 4.8 (120 reviews)'),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Next Available: Tomorrow', style: TextStyle(color: AppColors.secondary, fontWeight: FontWeight.bold)),
                      ElevatedButton(
                        onPressed: () {
                          _showBookingSheet(context, 'Dr. Smith ${index + 1}');
                        },
                        child: const Text('Book Now'),
                      ),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _showBookingSheet(BuildContext context, String doctorName) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Book $doctorName', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 16),
              const Text('Select Date', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: List.generate(5, (index) => _dateChip(index)),
                ),
              ),
              const SizedBox(height: 16),
              const Text('Select Time', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: ['09:00 AM', '11:30 AM', '02:00 PM', '04:30 PM'].map((time) => _timeChip(time)).toList(),
              ),
              const SizedBox(height: 32),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Appointment with $doctorName confirmed!')),
                  );
                },
                child: const Text('Confirm Booking'),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _dateChip(int index) {
    bool isSelected = index == 0;
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        'Oct ${10 + index}',
        style: TextStyle(color: isSelected ? Colors.white : AppColors.textPrimary, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _timeChip(String time) {
    bool isSelected = time == '09:00 AM';
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.primary : Colors.grey.shade200,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        time,
        style: TextStyle(color: isSelected ? Colors.white : AppColors.textPrimary, fontWeight: FontWeight.bold),
      ),
    );
  }
}
