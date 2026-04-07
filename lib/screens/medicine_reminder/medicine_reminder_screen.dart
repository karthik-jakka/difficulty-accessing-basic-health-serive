import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class MedicineReminderScreen extends StatelessWidget {
  const MedicineReminderScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Medicine Reminder'),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text('Today', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 16),
          _buildReminderCard(
            context,
            medicineName: 'Paracetamol',
            dosage: '1 Tablet',
            time: '08:00 AM',
            isTaken: true,
            icon: Icons.medication,
          ),
          _buildReminderCard(
            context,
            medicineName: 'Vitamin C',
            dosage: '1 Capsule',
            time: '01:00 PM',
            isTaken: false,
            icon: Icons.medication_liquid,
          ),
          _buildReminderCard(
            context,
            medicineName: 'Amoxicillin',
            dosage: '1 Tablet',
            time: '08:00 PM',
            isTaken: false,
            icon: Icons.medication,
          ),
        ],
      ),
    );
  }

  Widget _buildReminderCard(BuildContext context, {required String medicineName, required String dosage, required String time, required bool isTaken, required IconData icon}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isTaken ? AppColors.secondary.withOpacity(0.2) : Colors.orange.shade100,
          child: Icon(icon, color: isTaken ? AppColors.secondary : Colors.orange),
        ),
        title: Text(medicineName, style: TextStyle(fontWeight: FontWeight.bold, decoration: isTaken ? TextDecoration.lineThrough : null)),
        subtitle: Text('$dosage • $time'),
        trailing: isTaken 
            ? const Icon(Icons.check_circle, color: AppColors.secondary, size: 32)
            : IconButton(
                icon: const Icon(Icons.circle_outlined, size: 32),
                onPressed: () {},
              ),
      ),
    );
  }
}
