import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_car_rental/modules/showroom/showroom_details_controller.dart';
import 'package:flutter_car_rental/routes/app_routes.dart';

class ShowroomDetailsView extends StatelessWidget {
  const ShowroomDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ShowroomDetailsController());

    return Scaffold(
      appBar: AppBar(title: Text(controller.showroom.name)),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }
        if (controller.cars.isEmpty) {
          return const Center(
            child: Text("No cars available in this showroom"),
          );
        }
        return ListView.builder(
          itemCount: controller.cars.length,
          itemBuilder: (context, index) {
            final car = controller.cars[index];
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
                trailing: const Icon(Icons.arrow_forward),
                onTap: () {
                  Get.toNamed(Routes.DETAILS, arguments: car);
                },
              ),
            );
          },
        );
      }),
    );
  }
}
