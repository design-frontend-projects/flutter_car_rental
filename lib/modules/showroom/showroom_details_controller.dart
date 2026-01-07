import 'package:get/get.dart';
import 'package:flutter_car_rental/core/models/showroom.dart';
import 'package:flutter_car_rental/core/models/car.dart';
import 'package:flutter_car_rental/core/services/supabase_service.dart';

class ShowroomDetailsController extends GetxController {
  final SupabaseService _supabaseService = Get.find();
  late Showroom showroom;
  final RxList<Car> cars = <Car>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is Showroom) {
      showroom = Get.arguments as Showroom;
      fetchCars();
    }
  }

  Future<void> fetchCars() async {
    isLoading.value = true;
    try {
      // Logic: If showroom has car_ids, fetch those. OR select * from cars where showroom_id = id
      // The user asked for "link between showroom and cars add list of car id column"
      // So we check both or prioritize one.

      List<Car> fetchedCars = [];

      // Strategy 1: Fetch by showroom_id (Best practice)
      final response1 = await _supabaseService.client
          .from('cars')
          .select()
          .eq('showroom_id', showroom.id);
      final cars1 = (response1 as List).map((e) => Car.fromJson(e)).toList();
      fetchedCars.addAll(cars1);

      // Strategy 2: Fetch by car_ids array if existing and not already fetched
      if (showroom.carIds != null && showroom.carIds!.isNotEmpty) {
        final response2 = await _supabaseService.client
            .from('cars')
            .select()
            .filter('id', 'in', showroom.carIds!);
        final cars2 = (response2 as List).map((e) => Car.fromJson(e)).toList();

        // Merge without duplicates
        for (var car in cars2) {
          if (!fetchedCars.any((c) => c.id == car.id)) {
            fetchedCars.add(car);
          }
        }
      }

      cars.value = fetchedCars;
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch cars: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
