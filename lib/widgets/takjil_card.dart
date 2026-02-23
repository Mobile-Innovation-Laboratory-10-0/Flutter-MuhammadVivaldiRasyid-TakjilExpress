import 'package:flutter/material.dart';
// Pastikan path import ini benar (naik satu folder lalu masuk ke app/data/...)
import '../app/data/models/takjil_model.dart';

class TakjilCard extends StatelessWidget {
  final Takjil takjil;
  final VoidCallback onAdd;

  const TakjilCard({super.key, required this.takjil, required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.only(bottom: 15),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Menampilkan gambar dari URL API
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
            child: Image.network(
              takjil.image ?? '',
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              // Jika gambar gagal dimuat
              errorBuilder: (context, error, stackTrace) => 
                  const SizedBox(height: 180, child: Icon(Icons.broken_image, size: 50)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      takjil.name ?? 'Menu Takjil',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Rp ${takjil.price}",
                      style: TextStyle(color: Colors.green[700], fontWeight: FontWeight.w600),
                    ),
                  ],
                ),
                // Tombol untuk menambah ke favorit (Create)
                IconButton(
                  onPressed: onAdd,
                  icon: const Icon(Icons.add_shopping_cart, color: Colors.green),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}