import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_car_rental/modules/favorites/favorites_controller.dart';
import 'package:flutter_car_rental/routes/app_routes.dart';

class FavoritesView extends StatelessWidget {
  const FavoritesView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(FavoritesController()); // Ensure it's active

    return Scaffold(
      appBar: AppBar(title: const Text("Favorites")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.favorites.isEmpty) {
          return const Center(child: Text("No favorites yet"));
        }
        return ListView.builder(
          itemCount: controller.favorites.length,
          itemBuilder: (context, index) {
            final car = controller.favorites[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                leading: car.imageUrl != null
                    ? Image.network(
                        car.imageUrl!,
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                      )
                    : const Icon(Icons.directions_car),
                title: Text("${car.makeId ?? ''} ${car.modelId ?? ''}"),
                subtitle: Text("\$${car.price}"),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => controller.toggleFavorite(car),
                ),
                onTap: () => Get.toNamed(Routes.DETAILS, arguments: car),
              ),
            );
          },
        );
      }),
    );
  }
}
