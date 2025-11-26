import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    HomePage(),
    SearchPage(),
    SettingsPage(),
    AccountPage(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Assignment Solution'),
        backgroundColor: Colors.indigo,
      ),
      body: Center(
        child: _pages.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Account',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
      ),
    );
  }
}

// -----------------------------------------------------
// II. Page Widgets Implementation
// -----------------------------------------------------

// 1. Home Page: Text Fields and Button Interaction
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _inputController = TextEditingController();
  final TextEditingController _outputController = TextEditingController();

  void _printValue() {
    setState(() {
      _outputController.text = _inputController.text;
    });
  }

  @override
  void dispose() {
    _inputController.dispose();
    _outputController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          TextField(
            controller: _inputController,
            decoration: const InputDecoration(
              labelText: 'Input Text (Enter Value Here)',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 15),
          ElevatedButton(
            onPressed: _printValue,
            child: const Text('Print Value to Second Field'),
          ),
          const SizedBox(height: 15),
          TextField(
            controller: _outputController,
            readOnly: true, // Make the second field read-only
            decoration: const InputDecoration(
              labelText: 'Output Text (Value from First Field)',
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
    );
  }
}

// 2. Search Page: ListView with ListTile
class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  final List<String> items = const [
    'Item 1: Keyboard',
    'Item 2: Mouse',
    'Item 3: Monitor',
    'Item 4: Headphones',
    'Item 5: Webcam',
    'Item 6: Laptop',
  ];
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: items.length,
      itemBuilder: (context, index) {
        return ListTile(
          leading: const Icon(Icons.shopping_bag),
          title: Text(items[index]),
          subtitle: Text('Product ID: ${index + 1}'),
          trailing: const Icon(Icons.arrow_forward_ios),
          onTap: () {
            // Optional: Action on item tap
          },
        );
      },
    );
  }
}

// 3. Settings Page
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Settings Page',
        style: TextStyle(fontSize: 30, color: Colors.deepPurple),
      ),
    );
  }
}

// 4. Account Page
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'Account Page',
        style: TextStyle(fontSize: 30, color: Colors.orange),
      ),
    );
  }
}