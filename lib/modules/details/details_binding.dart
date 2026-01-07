import 'package:get/get.dart';
import 'package:flutter_car_rental/modules/details/details_controller.dart';

class DetailsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<DetailsController>(() => DetailsController());
  }
}
