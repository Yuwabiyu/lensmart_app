import 'package:flutter/material.dart';
import '../services/api_service.dart';

class ProductFormPage extends StatefulWidget {
  final Map? product;
  const ProductFormPage({super.key, this.product});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final descController = TextEditingController();
  final imageController = TextEditingController();
  final stockController = TextEditingController();
  final ratingController = TextEditingController();

  @override
  void initState() {
    super.initState();

    if (widget.product != null) {
      nameController.text = widget.product!['title'] ?? '';
      priceController.text = widget.product!['price'].toString();
      descController.text = widget.product!['description'] ?? '';
      imageController.text = widget.product!['image'] ?? '';
      stockController.text =
          widget.product!['rating']?['count']?.toString() ?? '0';
      ratingController.text =
          widget.product!['rating']?['rate']?.toString() ?? '4.5';
    }
  }

  void save() async {
    final name = nameController.text;
    final price = int.parse(priceController.text);
    final description = descController.text;
    final image = imageController.text;
    final stock = int.parse(stockController.text);
    final rating = double.parse(ratingController.text);

    if (widget.product == null) {
      await ApiService.addProduct(
        name,
        price,
        description,
        image,
        stock,
        rating,
      );
    } else {
      await ApiService.updateProduct(
        widget.product!['id'],
        name,
        price,
        description,
        image,
        stock,
        rating,
      );
    }

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product == null
            ? 'Tambah Produk'
            : 'Edit Produk'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Nama Produk'),
            ),
            TextField(
              controller: priceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Harga'),
            ),
            TextField(
              controller: descController,
              decoration: const InputDecoration(labelText: 'Deskripsi'),
            ),
            TextField(
              controller: imageController,
              decoration: const InputDecoration(
                labelText: 'URL Gambar',
                hintText: 'https://picsum.photos/400',
              ),
            ),
            TextField(
              controller: stockController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Stok'),
            ),
            TextField(
              controller: ratingController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Rating (1–5)'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: save,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                minimumSize: const Size(double.infinity, 48),
              ),
              child: const Text('SIMPAN'),
            ),
          ],
        ),
      ),
    );
  }
}
