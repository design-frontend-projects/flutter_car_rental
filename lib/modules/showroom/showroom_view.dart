import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_car_rental/modules/showroom/showroom_controller.dart';
import 'package:flutter_car_rental/routes/app_routes.dart';

class ShowroomView extends GetView<ShowroomController> {
  const ShowroomView({super.key});

  @override
  Widget build(BuildContext context) {
    // Ensure controller is loaded if not by binding (can use Get.put here too if lazy)
    Get.put(ShowroomController());

    return Scaffold(
      appBar: AppBar(title: const Text("Showrooms")),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.showrooms.isEmpty) {
          return const Center(child: Text("No showrooms found"));
        }
        return ListView.builder(
          itemCount: controller.showrooms.length,
          itemBuilder: (context, index) {
            final showroom = controller.showrooms[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ListTile(
                leading: const Icon(Icons.store, size: 40, color: Colors.blue),
                title: Text(
                  showroom.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(showroom.location ?? "No Location"),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {
                  Get.toNamed(Routes.SHOWROOM_DETAILS, arguments: showroom);
                },
              ),
            );
          },
        );
      }),
    );
  }
}
