import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MyApp());
}

// Root Widget 
class MyApp extends StatelessWidget {

  @override 
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'The Cocoa Bean',
      debugShowCheckedModeBanner: false,
      home: ShopPage(),
    );
  }
}

// Products Data 
final List<Map<String, String>> products = [
  {'name': 'Classic Dark',  'price': '\$5.50', 'emoji': '🍫', 'description': 'Rich, bold & deeply satisfying.'},
  {'name': 'Milk Velvet',   'price': '\$4.50', 'emoji': '🍬', 'description': 'Smooth, creamy & melt-in-your-mouth.'},
  {'name': 'Hazelnut Gold', 'price': '\$6.00', 'emoji': '🌰', 'description': 'Crunchy hazelnuts wrapped in silk.'},
  {'name': 'Caramel Silk',  'price': '\$5.00', 'emoji': '✨', 'description': 'Sweet caramel with a buttery finish.'},
  {'name': 'White Truffle', 'price': '\$6.50', 'emoji': '🤍', 'description': 'Delicate, rare & luxuriously smooth.'},
];

// Main Page 
class ShopPage extends StatefulWidget {
  
 @override
State<ShopPage> createState() => _ShopPageState();

}

class _ShopPageState extends State<ShopPage> {

  int currentIndex = 0;

  // Colors
  final Color darkBrown = Color(0xFF2b1b17);
  final Color cardBrown = Color(0xFF3e2723);
  final Color gold      = Color(0xFFd4af37);
  final Color white     = Color(0xFFFFFFFF);

  // Change product randomly
  void discoverAnother() {
    setState(() {
      int newIndex;
      do {
        newIndex = Random().nextInt(products.length);
      } while (newIndex == currentIndex);
      currentIndex = newIndex;
    });
  }

  // Show order confirmation
  void orderNow(String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('✅ Order placed for $name!'),
        backgroundColor: gold,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final product = products[currentIndex];

    return Scaffold(
      backgroundColor: darkBrown,
      appBar: AppBar(
        backgroundColor: Color(0xFF1a100d),
        centerTitle: true,
        title: Text(
          'The Cocoa Bean',
          style: TextStyle(color: gold, fontWeight: FontWeight.bold, fontSize: 22),
        ),
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // Label
              Text(
                "✦ Today's Pick ✦",
                style: TextStyle(color: gold, fontSize: 16, letterSpacing: 2),
              ),

              SizedBox(height: 24),

              // Hero Card
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(32),
                decoration: BoxDecoration(
                  color: cardBrown,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: gold, width: 1.5),
                  boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 20, offset: Offset(0, 10))],
                ),
                child: Column(
                  children: [
                    Text(product['emoji']!, style: TextStyle(fontSize: 80)),
                    SizedBox(height: 16),
                    Text(product['name']!, style: TextStyle(color: gold, fontSize: 28, fontWeight: FontWeight.bold)),
                    SizedBox(height: 8),
                    Text(product['description']!, style: TextStyle(color: Colors.white70, fontSize: 15), textAlign: TextAlign.center),
                    SizedBox(height: 12),
                    Text(product['price']!, style: TextStyle(color: white, fontSize: 22, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),

              SizedBox(height: 32),

              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => orderNow(product['name']!),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: gold,
                    foregroundColor: darkBrown,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: Text('Order Now 🍫', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
              ),

              SizedBox(height: 12),

              // Discover Another Button
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: discoverAnother,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: gold,
                    side: BorderSide(color: gold),
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: Text('Discover Another ✦', style: TextStyle(fontSize: 16)),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}