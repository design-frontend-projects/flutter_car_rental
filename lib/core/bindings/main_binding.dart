import 'package:get/get.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    // SupabaseService is already put in main.dart, but good to be explicit here or use it for other global controllers
    // Get.put(SupabaseService());
  }
}
