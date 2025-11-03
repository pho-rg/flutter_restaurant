import 'package:flutter/material.dart';

void main() {
  runApp(const RestaurantMenuApp());
}

class RestaurantMenuApp extends StatelessWidget {
  const RestaurantMenuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Menu Restaurant',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        useMaterial3: true,
      ),
      home: const MenuPage(),
    );
  }
}

// Structure d'un item
class Dish {
  final String name;
  final String description;
  final double price;
  final String imageUrl;
  final String category;

  const Dish({
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.category,
  });
}

class MenuPage extends StatefulWidget {
  const MenuPage({super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  String selectedCategory = 'Formules';

  // Liste des catégories
  final List<String> categories = [
    'Formules',
    'Entrées',
    'Plats',
    'Desserts',
    'Boissons',
  ];

  //Liste d'items
  final List<Dish> dishes = const [
    Dish(
      name: 'Formule Déjeuner',
      description: 'Entrée + Plat + Dessert + Boisson',
      price: 19.90,
      imageUrl: 'assets/images/formuleDejeuner.jpeg',
      category: 'Formules',
    ),
    Dish(
      name: 'Formule Express',
      description: 'Plat + Dessert au choix',
      price: 14.90,
      imageUrl: 'assets/images/formuleExpress.jpg',
      category: 'Formules',
    ),
    Dish(
      name: 'Formule Gourmande',
      description: 'Entrée + Plat + Café gourmand',
      price: 22.90,
      imageUrl: 'assets/images/formuleGourmande.jpg',
      category: 'Formules',
    ),

    // Entrees
    Dish(
      name: 'Gâteau de volaille',
      description: 'Foie de volaille, trippes de veau, sauce tomate',
      price: 8.50,
      imageUrl: 'assets/images/gateauDeVolaille.jpg',
      category: 'Entrées',
    ),
    Dish(
      name: 'Cervelle de Canuts',
      description: 'Fromage frais, lardon, roquette, oeuf',
      price: 7.00,
      imageUrl: 'assets/images/cervelleDeCanuts.jpeg',
      category: 'Entrées',
    ),
    Dish(
      name: 'Tatin de pieds de cochon',
      description: 'pieds de cochons, sauce financière, ciboulette',
      price: 12.50,
      imageUrl: 'assets/images/tatinPiedDeCochon.jpg',
      category: 'Entrées',
    ),
    Dish(
      name: 'Oeuf meurette',
      description: 'Oeuf, crème, persil',
      price: 6.50,
      imageUrl: 'assets/images/oeufMeurette.jpg',
      category: 'Entrées',
    ),

    // Plats
    Dish(
      name: 'Gambas rôties & risotto',
      description: 'gambas, risotto, champignon, parmesan',
      price: 16.90,
      imageUrl: 'assets/images/gambasRoties.jpeg',
      category: 'Plats',
    ),
    Dish(
      name: 'Andouillette de veau',
      description: 'Andouillette, purée de pomme de terre',
      price: 18.50,
      imageUrl: 'assets/images/andouillette.jpeg',
      category: 'Plats',
    ),
    Dish(
      name: 'Suprême de volaille',
      description: 'Poulet, vin blanc, frites',
      price: 15.00,
      imageUrl: 'supremeDeVolaille.jpg',
      category: 'Plats',
    ),
    Dish(
      name: 'Quenelle Lyonnaise',
      description: 'Quenelle de brochet, crème de beurre, riz',
      price: 22.00,
      imageUrl: 'assets/images/quenelle.jpeg',
      category: 'Plats',
    ),

    // Desserts
    Dish(
      name: 'Tarte à la praline',
      description: 'Praline',
      price: 7.50,
      imageUrl: 'assets/images/tartePraline.jpg',
      category: 'Desserts',
    ),
    Dish(
      name: 'Baba au vieux rhum',
      description: 'rhum arrangé',
      price: 8.00,
      imageUrl: 'assets/images/babaAuRhum.jpg',
      category: 'Desserts',
    ),
    Dish(
      name: 'Riz au lait praline',
      description: 'Riz au lait, praline',
      price: 7.00,
      imageUrl: 'assets/images/rizAuLait.jpg',
      category: 'Desserts',
    ),
    Dish(
      name: 'Crumble à la poire',
      description: 'Poire',
      price: 8.50,
      imageUrl: 'assets/images/crumble.jpg',
      category: 'Desserts',
    ),

    // Boissons
    Dish(
      name: 'Vallée du Rhône',
      description: 'Vin blanc',
      price: 5.50,
      imageUrl: 'assets/images/valleeDuRhone.jpg',
      category: 'Boissons',
    ),
    Dish(
      name: 'Magnum',
      description: 'Vin rouge',
      price: 3.00,
      imageUrl: 'assets/images/magnum.jpg',
      category: 'Boissons',
    ),
    Dish(
      name: 'Bourgogne',
      description: 'Vin rouge',
      price: 4.50,
      imageUrl: 'assets/images/bourgogne.jpg',
      category: 'Boissons',
    ),
    Dish(
      name: 'Côte de Provence',
      description: 'Vin rosé',
      price: 6.50,
      imageUrl: 'assets/images/coteDeProvence.png',
      category: 'Boissons',
    ),
  ];

  List<Dish> get filteredDishes {
    return dishes.where((dish) => dish.category == selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // header
      appBar: AppBar(
        title: const Text(
          'Bouchons du périph',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 2,
      ),
      body: Column(
        children: [
          // barre de categorie scroll horizontal
          _buildCategoryBar(),

          // liste d'item scroll vertical
          Expanded(
            child: _buildDishList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryBar() {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: Colors.red,
        boxShadow: [
          BoxShadow(
            color: Colors.grey,
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final category = categories[index];
          final isSelected = category == selectedCategory;

          return _buildCategoryButton(category, isSelected);
        },
      ),
    );
  }

  Widget _buildCategoryButton(String category, bool isSelected) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      child: Material(
        color: isSelected ? Colors.pinkAccent : Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: () {
            setState(() {
              selectedCategory = category;
            });
          },
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Center(
              child: Text(
                category,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDishList() {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: filteredDishes.length,
      itemBuilder: (context, index) {
        final dish = filteredDishes[index];
        return DishCard(dish: dish);
      },
    );
  }
}

class DishCard extends StatelessWidget {
  final Dish dish;

  const DishCard({
    super.key,
    required this.dish,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image du plat
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(12),
              ),
              child: Image.network(
                dish.imageUrl,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  // Widget de secours en cas d'erreur de chargement
                  return Container(
                    height: 180,
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.restaurant,
                      size: 60,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          dish.name,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                      ),

                      const SizedBox(width: 8),

                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '${dish.price.toStringAsFixed(2)} €',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    dish.description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.4,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}