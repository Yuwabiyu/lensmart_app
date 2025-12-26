import 'package:flutter/material.dart';
import '../services/api_service.dart';
import 'product_form_page.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  late Future<List<dynamic>> _productsFuture;

  @override
  void initState() {
    super.initState();
    _productsFuture = ApiService.getProducts();
  }

  // 🔥 DATA DUMMY KACAMATA (6 ITEM)
  final List<Map<String, dynamic>> dummyProducts = [
    {
      'id': 1,
      'name': 'Kacamata Anti Radiasi',
      'price': 250000,
      'image':
          'https://images.unsplash.com/photo-1511499767150-a48a237f0083',
      'rating': 4.8,
      'stock': 25,
    },
    {
      'id': 2,
      'name': 'Kacamata Minus Stylish',
      'price': 320000,
      'image':
          'https://images.unsplash.com/photo-1520975916090-3105956dac38',
      'rating': 4.7,
      'stock': 18,
    },
    {
      'id': 3,
      'name': 'Kacamata Blue Light',
      'price': 290000,
      'image':
          'https://images.unsplash.com/photo-1580894908361-967195033215',
      'rating': 4.9,
      'stock': 30,
    },
    {
      'id': 4,
      'name': 'Kacamata Frame Hitam',
      'price': 270000,
      'image':
          'https://images.unsplash.com/photo-1509695507497-903c140c43b0',
      'rating': 4.6,
      'stock': 22,
    },
    {
      'id': 5,
      'name': 'Kacamata Transparan',
      'price': 260000,
      'image':
          'https://images.unsplash.com/photo-1574258495973-f010dfbb5371',
      'rating': 4.5,
      'stock': 16,
    },
    
   {
  'id': 6,
  'name': 'Kacamata Premium Office',
  'price': 350000,
  'image':
      'https://images.unsplash.com/photo-1511499767150-a48a237f0083?w=800',
  'rating': 5.0,
  'stock': 12,
},

  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Produk'),
        backgroundColor: Colors.teal,
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ProductFormPage()),
          ).then((_) {
            setState(() {
              _productsFuture = ApiService.getProducts();
            });
          });
        },
      ),
      body: FutureBuilder<List<dynamic>>(
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ✅ BACKEND ADA → PAKE BACKEND
          // ❌ BACKEND KOSONG → PAKE DUMMY
          final products = (snapshot.hasData && snapshot.data!.isNotEmpty)
              ? snapshot.data!
              : dummyProducts;

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: products.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 0.72,
            ),
            itemBuilder: (context, index) {
              final p = products[index];

              return Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                child: InkWell(
                  onTap: () {}, // 👉 bisa diklik (tugas aman)
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(14),
                          ),
                          child: Image.network(
                            p['image'],
                            fit: BoxFit.cover,
                            width: double.infinity,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              p['name'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Rp ${p['price']}',
                              style: const TextStyle(
                                color: Colors.teal,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                const Icon(Icons.star,
                                    size: 16, color: Colors.orange),
                                const SizedBox(width: 4),
                                Text('${p['rating']}'),
                                const Spacer(),
                                Text(
                                  'Stok ${p['stock']}',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
