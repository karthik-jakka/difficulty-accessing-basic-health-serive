import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class EmergencySosScreen extends StatelessWidget {
  const EmergencySosScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Emergency Response'),
        backgroundColor: AppColors.warning,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  color: AppColors.warning.withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Container(
                    width: 150,
                    height: 150,
                    decoration: BoxDecoration(
                      color: AppColors.warning.withOpacity(0.3),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: InkWell(
                        onTap: () {
                          // Trigger SOS
                        },
                        borderRadius: BorderRadius.circular(100),
                        child: Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            color: AppColors.warning,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(color: AppColors.warning.withOpacity(0.6), blurRadius: 20, spreadRadius: 5),
                            ]
                          ),
                          child: const Center(
                            child: Text('SOS', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 48),
              const Text(
                'Press the button to send your Live Location to Emergency Contacts and call an Ambulance.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 48),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _emergencyActionBlock(context, Icons.local_hospital, 'Call Ambulance'),
                  _emergencyActionBlock(context, Icons.contacts, 'Alert Contacts'),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _emergencyActionBlock(BuildContext context, IconData icon, String title) {
    return Column(
      children: [
        CircleAvatar(
          radius: 30,
          backgroundColor: Colors.grey.shade200,
          child: IconButton(
            icon: Icon(icon, color: Colors.black, size: 30),
            onPressed: () {},
          ),
        ),
        const SizedBox(height: 8),
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      ],
    );
  }
}
