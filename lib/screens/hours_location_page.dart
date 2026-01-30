// lib/screens/hours_location_page.dart
import 'package:flutter/material.dart';
import '../theme.dart';

class HoursLocationPage extends StatelessWidget {
  const HoursLocationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Horaires et Localisation',
          style: AppStyles.titleMedium,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Horaires d\'ouverture',
              style: AppStyles.titleMedium,
            ),
            const SizedBox(height: 16),
            const ScheduleRow(day: 'Lundi - Vendredi', time: '09:00 - 18:00'),
            const ScheduleRow(day: 'Samedi', time: '10:00 - 16:00'),
            const ScheduleRow(day: 'Dimanche', time: 'Fermé'),
            const SizedBox(height: 32),
            Text(
              'Notre Localisation',
              style: AppStyles.titleMedium,
            ),
            const SizedBox(height: 16),
            const Text(
              'Ouagadougou, Burkina Faso\nSecteur 15, Rue Principale',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            const SizedBox(height: 24),
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  'Carte interactive (placeholder)',
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ScheduleRow extends StatelessWidget {
  final String day;
  final String time;

  const ScheduleRow({super.key, required this.day, required this.time});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(day, style: AppStyles.bodyText),
          Text(time, style: AppStyles.bodyText.copyWith(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}