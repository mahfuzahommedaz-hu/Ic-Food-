
import 'package:flutter/material.dart';

void main() {
  runApp(const IconicFoodApp());
}

class IconicFoodApp extends StatelessWidget {
  const IconicFoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ICONIC FOOD',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class Food {
  final String name;
  final String category;
  final double price;
  final String emoji;

  const Food({
    required this.name,
    required this.category,
    required this.price,
    required this.emoji,
  });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String selectedCategory = 'All';
  int cartCount = 0;

  final List<Food> foods = const [
    Food(
      name: 'Chicken Biryani',
      category: 'Biryani',
      price: 15,
      emoji: '🍗',
    ),
    Food(
      name: 'Beef Biryani',
      category: 'Biryani',
      price: 16,
      emoji: '🍛',
    ),
    Food(
      name: 'Mutton Biryani',
      category: 'Biryani',
      price: 17,
      emoji: '🍖',
    ),
    Food(
      name: 'Chicken Curry & Rice',
      category: 'Rice',
      price: 14,
      emoji: '🍲',
    ),
    Food(
      name: 'Chicken Chowmein',
      category: 'Fast Food',
      price: 15,
      emoji: '🍜',
    ),
    Food(
      name: 'Chicken Momo',
      category: 'Fast Food',
      price: 9,
      emoji: '🥟',
    ),
  ];

  final List<String> categories = [
    'All',
    'Biryani',
    'Rice',
    'Fast Food',
  ];

  @override
  Widget build(BuildContext context) {
    final filteredFoods = selectedCategory == 'All'
        ? foods
        : foods
            .where(
              (food) =>
                  food.category == selectedCategory,
            )
            .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        title: const Text(
          'ICONIC FOOD',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '🛒 $cartCount',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome to ICONIC FOOD',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Delicious food delivered to your door',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Food Categories',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 45,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: categories.map((category) {
                return Padding(
                  padding:
                      const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(category),
                    selected:
                        selectedCategory == category,
                    onSelected: (_) {
                      setState(() {
                        selectedCategory = category;
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Popular Foods',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          ...filteredFoods.map((food) {
            return Card(
              margin:
                  const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding:
                    const EdgeInsets.all(12),
                leading: CircleAvatar(
                  radius: 28,
                  backgroundColor:
                      Colors.orange.shade100,
                  child: Text(
                    food.emoji,
                    style:
                        const TextStyle(fontSize: 28),
                  ),
                ),
                title: Text(
                  food.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  '${food.price.toStringAsFixed(0)} SAR',
                  style: const TextStyle(
                    color: Colors.deepOrange,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                trailing: IconButton(
                  icon: const Icon(
                    Icons.add_circle,
                    color: Colors.orange,
                    size: 32,
                  ),
                  onPressed: () {
                    setState(() {
                      cartCount++;
                    });

                    ScaffoldMessenger.of(context)
                        .showSnackBar(
                      SnackBar(
                        content: Text(
                          '${food.name} added to cart',
                        ),
                        duration:
                            const Duration(seconds: 1),
                      ),
                    );
                  },
                ),
              ),
            );
          }),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.restaurant_menu),
            label: 'Menu',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
