import 'package:get/get.dart';
import 'package:flutter_car_rental/modules/dashboard/dashboard_controller.dart';
import 'package:flutter_car_rental/modules/home/home_controller.dart';
// Import other controllers as needed

class DashboardBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DashboardController>(() => DashboardController());
    Get.lazyPut<HomeController>(() => HomeController());
    // Lazy put others: FavoritesController, ProfileController, etc.
  }
}
