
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
  final int price;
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
  int cartCount = 0;
  String selectedCategory = 'All';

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
      category: 'Curry',
      price: 14,
      emoji: '🍲',
    ),
    Food(
      name: 'Beef Curry & Rice',
      category: 'Curry',
      price: 15,
      emoji: '🥘',
    ),
    Food(
      name: 'Chicken Chowmein',
      category: 'Fast Food',
      price: 15,
      emoji: '🍜',
    ),
    Food(
      name: 'Chicken Fried Rice',
      category: 'Fast Food',
      price: 15,
      emoji: '🍚',
    ),
    Food(
      name: 'Karak Tea',
      category: 'Drinks',
      price: 2,
      emoji: '☕',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final categories = [
      'All',
      'Biryani',
      'Curry',
      'Fast Food',
      'Drinks',
    ];

    final filteredFoods = selectedCategory == 'All'
        ? foods
        : foods
            .where(
              (food) => food.category == selectedCategory,
            )
            .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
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
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Cart items: $cartCount'),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            color: Colors.orange.shade50,
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Delicious Food',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6),
                Text('Fresh food delivered to your door'),
              ],
            ),
          ),
          SizedBox(
            height: 60,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.all(8),
              children: categories.map((category) {
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                  ),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: selectedCategory == category,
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
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredFoods.length,
              itemBuilder: (context, index) {
                final food = filteredFoods[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Text(
                      food.emoji,
                      style: const TextStyle(fontSize: 36),
                    ),
                    title: Text(
                      food.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text('${food.price} SAR'),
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
                      },
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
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
