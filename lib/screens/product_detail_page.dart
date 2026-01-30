// lib/screens/product_detail_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/cart_service.dart';
import 'cart_page.dart';

class ProductDetailPage extends StatefulWidget {
  final Map<String, dynamic> product;

  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  Map<String, Map<String, String>> productDetails = {
    'Kit construction': {
      'description': 'Kit complet de construction avec tous les outils essentiels pour vos projets de bricolage et de construction.',
      'details': 'Contient: tournevis, clés, marteau, niveau, mètre et bien d\'autres outils. Parfait pour les débutants.',
    },
    'cask': {
      'description': 'Casque de chantier professionnel offrant une protection maximale sur les chantiers et lors de vos travaux.',
      'details': 'Matériaux: Polycarbonate renforcé, Sangle réglable, Doublure confortable, Poids léger, Conforme aux normes de sécurité.',
    },
    'clés molette': {
      'description': 'Clés à molette réglables professionnelles pour tous vos travaux de plomberie et de mécanique.',
      'details': 'Longueur: 250mm, Capacité: jusqu\'à 35mm. Mâchoires chromées et robustes.',
    },
    'écrous': {
      'description': 'Écrous en acier inoxydable de différentes tailles pour tous vos projets d\'assemblage.',
      'details': 'Variété de tailles disponibles, Traitement galvanisé pour résistance à la corrosion.',
    },
    'gants de travail': {
      'description': 'Gants de travail robustes et confortables pour protéger vos mains lors de tous vos travaux.',
      'details': 'Matériau: Cuir véritable, Doublure coton douce, Protection contre les abrasions.',
    },
    'Kit clés': {
      'description': 'Ensemble complet de clés de différentes tailles pour tous vos besoins de serrage et dévissage.',
      'details': 'Contient: 15 clés de différentes tailles, Étui de rangement inclus, Acier forgé haute résistance.',
    },
    'Pince multiprise': {
      'description': 'Pince polyvalente pour saisir, tourner et couper. Outil indispensable pour tout bricoleur.',
      'details': 'Longueur: 200mm, Poignée ergonomique antidérapante, Lames affûtées en acier haut carbone.',
    },
    'Ampoules Tout types': {
      'description': 'Large sélection d\'ampoules LED et incandescentes pour tous les types de luminaires.',
      'details': 'Disponible en E27, E14, GU10, Consommation énergétique réduite, Durée de vie prolongée.',
    },
    'Armoire': {
      'description': 'Armoire de rangement spacieuse et durable pour organiser votre garage ou votre atelier.',
      'details': 'Dimensions: 200x100x50cm, Capacité de charge importante, 4 étagères ajustables.',
    },
    'Casiers': {
      'description': 'Casiers modulables pour organiser et stocker vos outils et matériaux de manière optimale.',
      'details': 'Compartiments ajustables, Structure en acier renforcé, Poids maximum par casier: 50kg.',
    },
    'Clés anciennes': {
      'description': 'Collection de clés anciennes authentiques pour collectionneurs et décorateurs.',
      'details': 'Matériau: Laiton et acier ancien, Styles variés, Parfait pour collections.',
    },
    'Lustre': {
      'description': 'Lustre élégant pour illuminer vos espaces avec style et raffinement.',
      'details': 'Design moderne, Compatible LED, 5 ampoules, Suspension ajustable.',
    },
    'Serrures': {
      'description': 'Serrures de sécurité haute performance pour portes et mobilier.',
      'details': 'Mécanisme de sécurité avancé, Acier inoxydable, Résistant aux tentatives de crochetage.',
    },
    'Table': {
      'description': 'Table robuste et élégante pour votre atelier ou espace de travail.',
      'details': 'Dimensions: 150x80x75cm, Bois massif traité, Capacité de charge: 200kg, Finition résistante.',
    },
  };

  @override
  Widget build(BuildContext context) {
    final cartService = Provider.of<CartService>(context);
    String productName = widget.product['name'];
    Map<String, String>? details = productDetails[productName] ?? {'description': 'Description non disponible', 'details': 'Détails non disponibles' };
    bool isInCart = cartService.isInCart(productName);
    int quantity = cartService.getQuantity(productName);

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
                        'Détails du produit',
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
                    Hero(
                      tag: widget.product['name'],
                      child: Container(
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
                            widget.product['image'],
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
                    ),
                    const SizedBox(height: 24),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Text(
                              productName,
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
                        widget.product['price'],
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
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            child: Text(
                              details['description'] ?? 'Description non disponible',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[700],
                                height: 1.5,
                              ),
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
                            'Détails',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF5C3D2E),
                            ),
                          ),
                          const SizedBox(height: 12),
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            child: Text(
                              details['details'] ?? 'Détails non disponibles',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey[700],
                                height: 1.5,
                              ),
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
                    cartService.addItem(widget.product);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('$productName ajouté au panier'),
                        backgroundColor: const Color(0xFF0A8754),
                        duration: const Duration(seconds: 5),
                        action: SnackBarAction(
                          label: 'Voir le panier',
                          textColor: Colors.white,
                          onPressed: () {
                            ScaffoldMessenger.of(context).hideCurrentSnackBar(); // Hide snackbar before navigation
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