import 'package:flutter/material.dart';
import '../../core/app_colors.dart';

class HospitalFinderScreen extends StatelessWidget {
  const HospitalFinderScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Nearby Hospitals'),
      ),
      body: Column(
        children: [
          // Mock Map Area
          Container(
            height: 250,
            width: double.infinity,
            color: Colors.grey.shade300,
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.map, size: 64, color: AppColors.textSecondary),
                  SizedBox(height: 8),
                  Text('Google Maps Placeholder'),
                  Text('(Mock Marker: City Hospital - 2.5 km)'),
                ],
              ),
            ),
          ),
          
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16.0),
              itemCount: 5,
              itemBuilder: (context, index) {
                final distance = (index + 1) * 1.2;
                return Card(
                  margin: const EdgeInsets.only(bottom: 16.0),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16.0),
                    leading: const CircleAvatar(
                      backgroundColor: AppColors.backgroundLightBlue,
                      child: Icon(Icons.local_hospital, color: AppColors.primary),
                    ),
                    title: Text('City Hospital ${index + 1}', style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text('$distance km away • Open 24/7'),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(Icons.star, color: Colors.orange, size: 16),
                            Text(' ${4.5 - (index * 0.1)}'),
                          ],
                        ),
                      ],
                    ),
                    trailing: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      ),
                      child: const Text('Directions'),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
