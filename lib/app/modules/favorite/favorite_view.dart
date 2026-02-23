import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../home/controllers/takjil_controller.dart';

class FavoriteView extends StatelessWidget {
  FavoriteView({super.key});

  final controller = Get.find<TakjilController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Keranjang Takjil"),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Obx(() {
        if (controller.favorites.isEmpty) {
          return const Center(
            child: Text("Belum ada takjil pilihanmu."),
          );
        }

        return ListView.builder(
          itemCount: controller.favorites.length,
          itemBuilder: (context, index) {
            final item = controller.favorites[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(item['strMealThumb'], width: 60, height: 60, fit: BoxFit.cover),
                ),
                title: Text(item['strMeal'], style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text("Catatan: ${item['note'] == '' ? 'Klik untuk tambah catatan' : item['note']}"),
                trailing: IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                  // DELETE: Menghapus item dari local storage
                  onPressed: () => controller.removeFav(item['idMeal']),
                ),
                // UPDATE: Menambah atau mengubah catatan saat item diklik
                onTap: () => _showEditNoteDialog(item['idMeal'], item['note']),
              ),
            );
          },
        );
      }),
    );
  }

  void _showEditNoteDialog(String id, String currentNote) {
    final noteController = TextEditingController(text: currentNote);
    Get.defaultDialog(
      title: "Tambah Catatan",
      content: TextField(
        controller: noteController,
        decoration: const InputDecoration(hintText: "Contoh: Beli 2 bungkus"),
      ),
      textConfirm: "Simpan",
      confirmTextColor: Colors.white,
      buttonColor: Colors.green,
      onConfirm: () {
        controller.editNote(id, noteController.text);
        Get.back(); // Tutup dialog
      },
    );
  }
}