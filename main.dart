
import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: ProductListScreen(),
    debugShowCheckedModeBanner: false,
  ));
}

class ProductListScreen extends StatelessWidget {
  const ProductListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101820),
      appBar: AppBar(
        title: const Text('EXERCISE 02', style: TextStyle(color: Color(0xFF03C0FF), 

fontSize: 14)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          const Padding(
            padding: EdgeInsets.fromLTRB(16, 10, 16, 30),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Passing and\nReturning Data',
                style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold, height: 1.1),
              ),
            ),
          ),
          Padding(
            padding: const 

EdgeInsets.symmetric(horizontal: 16.0),
            child: Card(
              color: const Color(0xFF1A212A),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    const Icon(Icons.shopping_cart, size: 50, color: Color(0xFF03C0FF)),
                    const SizedBox(height: 10),
                    const Text('Product List', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      icon: const 

Icon(Icons.description, color: Color(0xFF03C0FF)),
                      label: const Text('View Details (Smartphone)', style: TextStyle(color: Color(0xFF03C0FF))),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white10,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                      ),
                      onPressed: () async {
                        final result = await Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ProductDetailsScreen(productName: 'Smartphone')),

                        );
                        if (result != null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(result, style: const TextStyle(fontWeight: FontWeight.bold)),
                              backgroundColor: Colors.orange,
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),

            ),
          ),
        ],
      ),
    );
  }
}

class ProductDetailsScreen extends StatelessWidget {
  final String productName;
  const ProductDetailsScreen({super.key, required this.productName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF101820),
      appBar: AppBar(
        title: const Text('Product Details', 

style: TextStyle(color: Color(0xFF03C0FF))),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Color(0xFF03C0FF)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.phone_android, size: 100, color: Colors.white),
            const SizedBox(height: 20),
            Text('Product: $productName', style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),

            ElevatedButton.icon(
              icon: const Icon(Icons.star, color: Color(0xFF101820)),
              label: const Text('Add to Favorites'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF0D6EFD),
                foregroundColor: const Color(0xFF101820),
              ),
              onPressed: () => Navigator.pop(context, 'Added to favorites ✅'),
            ),
          ],
        ),
      ),
    );
  }
}
