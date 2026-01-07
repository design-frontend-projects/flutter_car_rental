import 'package:get/get.dart';
import 'package:flutter_car_rental/core/models/car.dart';

class DetailsController extends GetxController {
  late Car car;
  final RxInt currentImageIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is Car) {
      car = Get.arguments as Car;
    }
  }

  void onPageChanged(int index) {
    currentImageIndex.value = index;
  }
}
