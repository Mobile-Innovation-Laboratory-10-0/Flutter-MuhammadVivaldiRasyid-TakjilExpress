import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/takjil_controller.dart';
import '../../../widgets/takjil_card.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final controller = Get.put(TakjilController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Takjil Market 🌙"),
        centerTitle: true,
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_basket_rounded),
            onPressed: () => Get.toNamed('/favorite'),
          )
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.green),
          );
        }
        
        return ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: controller.takjilList.length,
          itemBuilder: (context, index) {
            final dataTakjil = controller.takjilList[index];
            return TakjilCard(
              takjil: dataTakjil,
              onAdd: () => controller.addToFavorite(dataTakjil),
            );
          },
        );
      }),
    );
  }
}