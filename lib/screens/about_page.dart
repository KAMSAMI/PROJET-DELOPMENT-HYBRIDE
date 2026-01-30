// lib/screens/about_page.dart
import 'package:flutter/material.dart';
import '../theme.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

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
          'À propos de la boutique',
          style: AppStyles.titleMedium,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                'assets/images/sami.jpeg',
                width: 150,
                height: 150,
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Notre Histoire',
              style: AppStyles.titleMedium,
            ),
            const SizedBox(height: 16),
            Text(
              'Nous sommes une boutique en ligne dédiée à offrir les meilleurs produits authentiques du Burkina Faso. Fondée en 2020, notre mission est de rendre accessible les produits quincaillers à un public plus large.',
              style: AppStyles.bodyText,
            ),
            const SizedBox(height: 24),
            Text(
              'Nos Valeurs',
              style: AppStyles.titleMedium,
            ),
            const SizedBox(height: 16),
            const BulletPoint(text: 'Qualité premium'),
            const BulletPoint(text: 'Produits authentiques'),
            const BulletPoint(text: 'Soutien aux artisans locaux'),
            const BulletPoint(text: 'Livraison rapide'),
          ],
        ),
      ),
    );
  }
}

class BulletPoint extends StatelessWidget {
  final String text;

  const BulletPoint({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 16)),
          Expanded(child: Text(text, style: AppStyles.bodyText)),
        ],
      ),
    );
  }
}