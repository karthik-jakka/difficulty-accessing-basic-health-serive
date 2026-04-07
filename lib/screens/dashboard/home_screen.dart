import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../hospital_finder/hospital_finder_screen.dart';
import '../appointment_booking/appointment_booking_screen.dart';
import '../telemedicine/telemedicine_screen.dart';
import '../medicine_reminder/medicine_reminder_screen.dart';
import '../emergency_sos/emergency_sos_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              const SizedBox(height: 16),
              const Text(
                'Welcome to HealthBridge,',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.primary),
              ),
              const SizedBox(height: 8),
              Text(
                'How can we help you today?',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 24),

              // SOS Button
              InkWell(
                onTap: () {
                  Navigator.of(context).push(MaterialPageRoute(builder: (_) => const EmergencySosScreen()));
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(
                    color: AppColors.warning,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(color: AppColors.warning.withOpacity(0.4), blurRadius: 10, offset: const Offset(0, 4))
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      'EMERGENCY SOS',
                      style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),

              // Services Grid
              Text(
                'Services',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: [
                  _buildServiceCard(
                    context,
                    title: 'Find\nHospitals',
                    icon: Icons.local_hospital,
                    color: Colors.blue.shade100,
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const HospitalFinderScreen())),
                  ),
                  _buildServiceCard(
                    context,
                    title: 'Book\nAppointment',
                    icon: Icons.calendar_month,
                    color: Colors.purple.shade100,
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AppointmentBookingScreen())),
                  ),
                  _buildServiceCard(
                    context,
                    title: 'Online\nConsultation',
                    icon: Icons.video_call,
                    color: Colors.orange.shade100,
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const TelemedicineScreen())),
                  ),
                  _buildServiceCard(
                    context,
                    title: 'Medicine\nReminder',
                    icon: Icons.medication,
                    color: Colors.green.shade100,
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const MedicineReminderScreen())),
                  ),
                ],
              ),
              const SizedBox(height: 32),

              // Health Tips
              Text(
                'Health Tips',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Icon(Icons.water_drop, color: AppColors.primary, size: 40),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Stay Hydrated', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                            SizedBox(height: 4),
                            Text('Drink at least 8 glasses of water daily to maintain a healthy body.'),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildServiceCard(BuildContext context, {required String title, required IconData icon, required Color color, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.5),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color, width: 2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 48, color: AppColors.textPrimary),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}
