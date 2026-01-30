// lib/screens/menu_page.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'product_detail_page.dart';
import '../services/cart_service.dart';
import 'cart_page.dart';

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  String _selectedCategory = 'Tous';
  String _searchQuery = '';

  final List<String> _categories = ['Tous', 'Accessoires', 'Meubles/Maison'];

  final List<Map<String, dynamic>> _products = [
    {
      'name': 'Kit construction',
      'category': 'Accessoires',
      'price': '25000 FCFA',
      'image': 'assets/images/accessoires/accessoires.jpeg',
      'type': 'Accessoires',
    },
    {
      'name': 'cask',
      'category': 'Accessoires',
      'price': '5000 FCFA',
      'image': 'assets/images/accessoires/cask.png',
      'type': 'Accessoires',
    },
    { 
      'name': 'clés molette',
      'category': 'Accessoires',
      'price': '2500 FCFA',
      'image': 'assets/images/accessoires/molette.jpg',
      'type': 'Accessoires',
    },
    {
      'name': 'écrous',
      'category': 'Accessoires',
      'price': '500 FCFA',
      'image': 'assets/images/accessoires/écrou.png',
      'type': 'Accessoires',
    },
    {
      'name': 'gants de travail',
      'category': 'Accessoires',
      'price': '3000 FCFA',
      'image': 'assets/images/accessoires/gants_2.png',
      'type': 'Accessoires',
    },
    {
      'name': 'Kit clés',
      'category': 'Accessoires',
      'price': '15000 FCFA',
      'image': 'assets/images/accessoires/kit.jpg',
      'type': 'Accessoires',
    },
    {
      'name': 'Pince multiprise',
      'category': 'Accessoires',
      'price': '1500 FCFA',
      'image': 'assets/images/accessoires/pince.jpg',
      'type': 'Accessoires',
    },
    {
      'name': 'Ampoules Tout types',
      'category': 'Meubles/Maison',
      'price': '1100 FCFA',
      'image': 'assets/images/Meubles/ampoules.jpg',
      'type': 'Meubles/Maison',
    },
    {
      'name': 'Armoire',
      'category': 'Meubles/Maison',
      'price': '11000 FCFA',
      'image': 'assets/images/Meubles/armoire.jpg',
      'type': 'Meubles/Maison',
    },
    {
      'name': 'Casiers',
      'category': 'Meubles/Maison',
      'price': '13000 FCFA',
      'image': 'assets/images/Meubles/casier.jpg',
      'type': 'Meubles/Maison',
    },
    {
      'name': 'Clés anciennes',
      'category': 'Meubles/Maison',
      'price': '7000 FCFA',
      'image': 'assets/images/Meubles/cles_anciennes.jpg',
      'type': 'Meubles/Maison',
    },
        {
      'name': 'Lustre',
      'category': 'Meubles/Maison',
      'price': '18000 FCFA',
      'image': 'assets/images/Meubles/lustre.jpg',
      'type': 'Meubles/Maison',
    },
        {
      'name': 'Serrures',
      'category': 'Meubles/Maison',
      'price': '6000 FCFA',
      'image': 'assets/images/Meubles/serrure.jpg',
      'type': 'Meubles/Maison',
    },
        {
      'name': 'Table',
      'category': 'Meubles/Maison',
      'price': '30000 FCFA',
      'image': 'assets/images/Meubles/table.jpg',
      'type': 'Meubles/Maison',
    },
  ];

  List<Map<String, dynamic>> get _filteredProducts {
    List<Map<String, dynamic>> results = _products;
    
    // Filtre par catégorie
    if (_selectedCategory != 'Tous') {
      results = results.where((product) => product['type'] == _selectedCategory).toList();
    }
    
    // Filtre par requête
    if (_searchQuery.isNotEmpty) {
      results = results.where((product) => 
        product['name'].toString().toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }
    
    return results;
  }

  @override
  Widget build(BuildContext context) {
    final cartService = Provider.of<CartService>(context);
    List<Map<String, dynamic>> filteredProducts = _filteredProducts;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F3E9),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F3E9),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Color(0xFF5C3D2E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Nos Produits',
          style: TextStyle(
            color: Color(0xFF5C3D2E),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart, color: Color(0xFF5C3D2E)),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const CartPage()),
                  );
                },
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
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Colors.white,
                      border: Border.all(color: Colors.grey.shade300),
                    ),
                    child: Row(
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(left: 8.0),
                          child: Icon(Icons.search, color: Colors.grey),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            onChanged: (value) {
                              setState(() {
                                _searchQuery = value;
                              });
                            },
                            decoration: const InputDecoration(
                              hintText: 'Rechercher...',
                              border: InputBorder.none,
                              hintStyle: TextStyle(color: Colors.grey),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: ChoiceChip(
                    label: Text(_categories[index]),
                    selected: _selectedCategory == _categories[index],
                    onSelected: (selected) {
                      setState(() {
                        _selectedCategory = _categories[index];
                      });
                    },
                    backgroundColor: Colors.white,
                    selectedColor: const Color(0xFF0A8754),
                    labelStyle: TextStyle(
                      color: _selectedCategory == _categories[index] ? Colors.white : const Color(0xFF5C3D2E),
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              padding: const EdgeInsets.all(16),
              itemCount: filteredProducts.length,
              itemBuilder: (context, index) {
                final product = filteredProducts[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ProductDetailPage(product: product),
                      ),
                    );
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16), // Changed border radius
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1), // Slightly darker shadow
                          blurRadius: 6,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Hero(
                            tag: product['name'],
                            child: ClipRRect(
                              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                              child: Image.asset(
                                product['image'],
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product['name'],
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF5C3D2E),
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                product['price'],
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFD35400),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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