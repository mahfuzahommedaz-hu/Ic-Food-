import 'package:flutter/material.dart';

void main() {
  runApp(const IconicFoodApp());
}

const orange = Color(0xFFFFA52B);
const green = Color(0xFF70B85F);
const dark = Color(0xFF101810);

class IconicFoodApp extends StatelessWidget {
  const IconicFoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ICONIC FOOD',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: dark,
        colorScheme: const ColorScheme.dark(
          primary: orange,
          secondary: green,
        ),
      ),
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final username = TextEditingController();
  final password = TextEditingController();
  String error = '';

  final accounts = {
    'owner': ['123456', 'OWNER'],
    'branch1': ['123456', 'RESTAURANT 1 MANAGER'],
    'branch2': ['123456', 'RESTAURANT 2 MANAGER'],
    'branch3': ['123456', 'RESTAURANT 3 MANAGER'],
  };

  void login() {
    final account = accounts[username.text.trim()];
    if (account != null && account[0] == password.text) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => DashboardPage(role: account[1]),
        ),
      );
    } else {
      setState(() => error = 'Wrong username or password');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            children: [
              const Icon(Icons.restaurant, color: orange, size: 85),
              const SizedBox(height: 15),
              const Text(
                'ICONIC FOOD',
                style: TextStyle(
                  color: orange,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Text('ORDER • EAT • ENJOY',
                  style: TextStyle(color: green)),
              const SizedBox(height: 35),
              TextField(
                controller: username,
                decoration: const InputDecoration(
                  labelText: 'Username',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              const SizedBox(height: 18),
              TextField(
                controller: password,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.lock),
                ),
              ),
              const SizedBox(height: 12),
              Text(error, style: const TextStyle(color: Colors.red)),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: login,
                  child: const Text('LOGIN'),
                ),
              ),
              const SizedBox(height: 25),
              const Text(
                'DEMO LOGIN\n'
                'Owner: owner / 123456\n'
                'Restaurant 1: branch1 / 123456\n'
                'Restaurant 2: branch2 / 123456\n'
                'Restaurant 3: branch3 / 123456',
                textAlign: TextAlign.center,
                style: TextStyle(color: green, height: 1.8),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  final String role;

  const DashboardPage({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ICONIC FOOD'),
        backgroundColor: dark,
        actions: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.admin_panel_settings,
                color: orange, size: 75),
            const SizedBox(height: 20),
            const Text(
              'WELCOME',
              style: TextStyle(
                color: orange,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(role,
                style: const TextStyle(color: green, fontSize: 20)),
            const SizedBox(height: 20),
            const Text('ICONIC RESTAURANT GROUP'),
          ],
        ),
      ),
    );
  }
}
