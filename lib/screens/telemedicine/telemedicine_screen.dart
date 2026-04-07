import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class TelemedicineScreen extends StatelessWidget {
  const TelemedicineScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Online Consultation'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Active Consultation Placeholder
            Card(
              color: AppColors.backgroundLightBlue,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Ongoing Call', style: TextStyle(color: AppColors.secondary, fontWeight: FontWeight.bold)),
                        Icon(Icons.fiber_manual_record, color: Colors.red, size: 16),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Container(
                      height: 200,
                      decoration: BoxDecoration(
                        color: Colors.black87,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.person, size: 64, color: Colors.white54),
                            SizedBox(height: 8),
                            Text('Dr. Sarah Connor', style: TextStyle(color: Colors.white, fontSize: 18)),
                            Text('Connected', style: TextStyle(color: Colors.white54)),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          child: IconButton(icon: const Icon(Icons.mic_off, color: Colors.black), onPressed: () {}),
                        ),
                        CircleAvatar(
                          backgroundColor: Colors.red,
                          radius: 30,
                          child: IconButton(icon: const Icon(Icons.call_end, color: Colors.white), onPressed: () {}),
                        ),
                        CircleAvatar(
                          backgroundColor: Colors.white,
                          child: IconButton(icon: const Icon(Icons.videocam_off, color: Colors.black), onPressed: () {}),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            
            // Upcoming Consultations
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Upcoming Consultations', style: Theme.of(context).textTheme.titleLarge),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: 2,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: AppColors.primary,
                        child: Icon(Icons.video_call, color: Colors.white),
                      ),
                      title: Text('Dr. John Doe ${index + 1}'),
                      subtitle: const Text('Today, 03:00 PM'),
                      trailing: const Text('Waiting', style: TextStyle(color: Colors.orange, fontWeight: FontWeight.bold)),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
