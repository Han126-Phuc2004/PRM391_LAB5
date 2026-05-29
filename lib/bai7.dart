import 'package:flutter/material.dart';

void main() {
  runApp(const CoffeeShopApp());
}

class CoffeeShopApp extends StatelessWidget {
  const CoffeeShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.brown,
        useMaterial3: true,
      ),
      home: const CoffeeShopScreen(),
    );
  }
}

class CoffeeShopScreen extends StatefulWidget {
  const CoffeeShopScreen({super.key});

  @override
  State<CoffeeShopScreen> createState() => _CoffeeShopScreenState();
}

class _CoffeeShopScreenState extends State<CoffeeShopScreen> {
  // Quantities for each item
  int _coffeeQty = 0;
  int _milkTeaQty = 0;
  int _cakeQty = 0;

  // Prices
  final double _coffeePrice = 2.0;
  final double _milkTeaPrice = 3.5;
  final double _cakePrice = 2.5;

  double get _totalPrice => 
      (_coffeeQty * _coffeePrice) + 
      (_milkTeaQty * _milkTeaPrice) + 
      (_cakeQty * _cakePrice);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coffee Shop Ordering'),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Expanded(
              child: ListView(
                children: [
                  _buildMenuItem(
                    'Coffee', 
                    _coffeePrice, 
                    _coffeeQty, 
                    (val) => setState(() => _coffeeQty = val),
                    Icons.coffee,
                  ),
                  _buildMenuItem(
                    'Milk Tea', 
                    _milkTeaPrice, 
                    _milkTeaQty, 
                    (val) => setState(() => _milkTeaQty = val),
                    Icons.local_drink,
                  ),
                  _buildMenuItem(
                    'Cake', 
                    _cakePrice, 
                    _cakeQty, 
                    (val) => setState(() => _cakeQty = val),
                    Icons.cake,
                  ),
                ],
              ),
            ),
            const Divider(thickness: 2),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total Price:',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    '\$${_totalPrice.toStringAsFixed(2)}',
                    style: const TextStyle(
                      fontSize: 28, 
                      fontWeight: FontWeight.bold, 
                      color: Colors.brown
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _totalPrice > 0 ? () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Order placed successfully!')),
                  );
                } : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Place Order', style: TextStyle(fontSize: 18)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuItem(String name, double price, int quantity, Function(int) onChanged, IconData icon) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Icon(icon, size: 40, color: Colors.brown),
            const SizedBox(width: 15),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('\$${price.toStringAsFixed(2)}', style: TextStyle(color: Colors.grey[600])),
                ],
              ),
            ),
            Row(
              children: [
                IconButton(
                  onPressed: quantity > 0 ? () => onChanged(quantity - 1) : null,
                  icon: const Icon(Icons.remove_circle_outline),
                  color: Colors.red,
                ),
                Text('$quantity', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                IconButton(
                  onPressed: () => onChanged(quantity + 1),
                  icon: const Icon(Icons.add_circle_outline),
                  color: Colors.green,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
