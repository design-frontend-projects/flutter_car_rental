import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_car_rental/modules/home/home_controller.dart';
import 'package:flutter_car_rental/routes/app_routes.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Car Rental'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // Show Search Delegate or navigate to search
            },
          ),
          IconButton(
            icon: const Icon(Icons.store),
            onPressed: () => Get.toNamed(Routes.SHOWROOM),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Chips (Makes)
          SizedBox(
            height: 60,
            child: Obx(() {
              if (controller.isLoading.value && controller.makes.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              return ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: controller.makes.length,
                itemBuilder: (context, index) {
                  final make = controller.makes[index];
                  final isSelected = controller.selectedMakeId.value == make.id;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(make.name),
                      selected: isSelected,
                      onSelected: (selected) =>
                          controller.filterByMake(make.id),
                    ),
                  );
                },
              );
            }),
          ),

          Expanded(
            child: Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }
              if (controller.cars.isEmpty) {
                return const Center(child: Text("No cars found"));
              }
              return ListView.builder(
                itemCount: controller.cars.length,
                itemBuilder: (context, index) {
                  final car = controller.cars[index];
                  return Card(
                    margin: const EdgeInsets.all(16),
                    child: InkWell(
                      onTap: () => Get.toNamed(Routes.DETAILS, arguments: car),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            height: 200,
                            color: Colors.grey[300],
                            child: car.imageUrl != null
                                ? Image.network(
                                    car.imageUrl!,
                                    fit: BoxFit.cover,
                                  )
                                : const Center(
                                    child: Icon(Icons.directions_car, size: 50),
                                  ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "${car.makeId ?? ''} ${car.modelId ?? ''}",
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                Text(
                                  "\$${car.price}",
                                  style: Theme.of(context).textTheme.titleMedium
                                      ?.copyWith(color: Colors.green),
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
            }),
          ),
        ],
      ),
    );
  }
}
