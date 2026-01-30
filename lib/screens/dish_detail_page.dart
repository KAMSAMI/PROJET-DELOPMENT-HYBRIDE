// lib/screens/dish_detail_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/cart_service.dart';
import 'cart_page.dart';

class DishDetailPage extends StatefulWidget {
  final Map<String, dynamic> dish;

  const DishDetailPage({super.key, required this.dish});

  @override
  State<DishDetailPage> createState() => _DishDetailPageState();
}

class _DishDetailPageState extends State<DishDetailPage> {
  Map<String, Map<String, String>> dishDetails = {
    'Kit construction': {
      'description': 'Kit complet de construction avec tous les outils essentiels pour vos projets de bricolage et de construction.',
      'composition': 'Matériaux: Acier inoxydable, plastique renforcé, bois traité',
    },
    'cask': {
      'description': 'Casque de chantier professionnel offrant une protection maximale sur les chantiers et lors de vos travaux.',
      'composition': 'Matériaux: Polycarbonate renforcé, sangle réglable, doublure confortable',
    },
    'clés molette': {
      'description': 'Clés à molette réglables professionnelles pour tous vos travaux de plomberie et de mécanique.',
      'composition': 'Matériaux: Acier chromé, chrome-vanadium',
    },
    'écrous': {
      'description': 'Écrous en acier inoxydable de différentes tailles pour tous vos projets d\'assemblage.',
      'composition': 'Matériaux: Acier inoxydable galvanisé',
    },
    'gants de travail': {
      'description': 'Gants de travail robustes et confortables pour protéger vos mains lors de tous vos travaux.',
      'composition': 'Matériaux: Cuir, coton, élastique',
    },
    'Kit clés': {
      'description': 'Ensemble complet de clés de différentes tailles pour tous vos besoins de serrage et dévissage.',
      'composition': 'Matériaux: Acier forgé, revêtement résistant',
    },
    'Pince multiprise': {
      'description': 'Pince polyvalente pour saisir, tourner et couper. Outil indispensable pour tout bricoleur.',
      'composition': 'Matériaux: Acier haut carbone, poignée ergonomique',
    },
    'Ampoules Tout types': {
      'description': 'Large sélection d\'ampoules LED et incandescentes pour tous les types de luminaires.',
      'composition': 'Matériaux: Verre, filament tungstène, culot en laiton',
    },
    'Armoire': {
      'description': 'Armoire de rangement spacieuse et durable pour organiser votre garage ou votre atelier.',
      'composition': 'Matériaux: Bois traité, métal galvanisé, verrous sécurisés',
    },
    'Casiers': {
      'description': 'Casiers modulables pour organiser et stocker vos outils et matériaux de manière optimale.',
      'composition': 'Matériaux: Acier, compartiments ajustables',
    },
    'Clés anciennes': {
      'description': 'Collection de clés anciennes authentiques pour collectionneurs et décorateurs.',
      'composition': 'Matériaux: Laiton, acier ancien',
    },
    'Lustre': {
      'description': 'Lustre élégant pour illuminer vos espaces avec style et raffinement.',
      'composition': 'Matériaux: Cristal, métal chromé, LED compatible',
    },
    'Serrures': {
      'description': 'Serrures de sécurité haute performance pour portes et mobilier.',
      'composition': 'Matériaux: Acier inoxydable, mécanisme de sécurité avancé',
    },
    'Table': {
      'description': 'Table robuste et élégante pour votre atelier ou espace de travail.',
      'composition': 'Matériaux: Bois massif, pieds renforcés, finition résistante',
    },
  };

  @override
  Widget build(BuildContext context) {
    final cartService = Provider.of<CartService>(context);
    String dishName = widget.dish['name'];
    Map<String, String>? details = dishDetails[dishName];
    bool isInCart = cartService.isInCart(dishName);
    int quantity = cartService.getQuantity(dishName);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F3E9),
      body: SafeArea(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const Icon(
                          Icons.arrow_back_ios,
                          color: Color(0xFF5C3D2E),
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        'Détails du plat',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF5C3D2E),
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const CartPage()),
                      );
                    },
                    child: Stack(
                      children: [
                        const Icon(
                          Icons.shopping_cart_outlined,
                          color: Color(0xFF5C3D2E),
                          size: 28,
                        ),
                        if (cartService.totalItems > 0)
                          Positioned(
                            right: 0,
                            top: 0,
                            child: Container(
                              padding: const EdgeInsets.all(2),
                              decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              constraints: const BoxConstraints(
                                minWidth: 16,
                                minHeight: 16,
                              ),
                              child: Text(
                                '${cartService.totalItems}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      height: 300,
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      decoration: BoxDecoration(
                        color: Colors.grey[200],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          widget.dish['image'],
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '400',
                                  style: TextStyle(
                                    fontSize: 48,
                                    color: Colors.grey[400],
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                                Text(
                                  '×',
                                  style: TextStyle(
                                    fontSize: 32,
                                    color: Colors.grey[400],
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                                Text(
                                  '300',
                                  style: TextStyle(
                                    fontSize: 48,
                                    color: Colors.grey[400],
                                    fontWeight: FontWeight.w300,
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              dishName,
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF5C3D2E),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        widget.dish['price'],
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey[600],
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Description',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF5C3D2E),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            details?['description'] ?? 'Description non disponible',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[700],
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 32),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Caractéristiques',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF5C3D2E),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            details?['composition'] ?? 'Composition non disponible',
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[700],
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: () {
                    cartService.addItem(widget.dish);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('$dishName ajouté au panier'),
                        backgroundColor: const Color(0xFF0A8754),
                        duration: const Duration(seconds: 5),
                        action: SnackBarAction(
                          label: 'Voir le panier',
                          textColor: Colors.white,
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => const CartPage()),
                            );
                          },
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0A8754),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(28),
                    ),
                  ),
                  child: Text(
                    isInCart ? 'Ajouter encore ($quantity dans le panier)' : 'Ajouter au panier',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}