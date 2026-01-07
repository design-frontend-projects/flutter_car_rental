import 'package:get/get.dart';
import 'package:flutter_car_rental/core/models/car.dart';
import 'package:flutter_car_rental/core/services/supabase_service.dart';

class FavoritesController extends GetxController {
  final SupabaseService _supabaseService = Get.find();
  final RxList<Car> favorites = <Car>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchFavorites();
  }

  Future<void> fetchFavorites() async {
    final userId = _supabaseService.client.auth.currentUser?.id;
    if (userId == null) {
      favorites.clear(); // Or show empty
      isLoading.value = false;
      return;
    }

    isLoading.value = true;
    try {
      final response = await _supabaseService.client
          .from('favorites')
          .select('car_id, cars(*)') // Select car_id and join cars table
          .eq('user_id', userId);

      final data = response as List;
      // The response structure might be [{car_id: ..., cars: {id: ..., ...}}]
      // We extract the 'cars' object.
      favorites.value = data.map((e) => Car.fromJson(e['cars'])).toList();
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch favorites");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> toggleFavorite(Car car) async {
    final userId = _supabaseService.client.auth.currentUser?.id;
    if (userId == null) return;

    // Check if already favorite
    final isFav = favorites.any((c) => c.id == car.id);

    try {
      if (isFav) {
        await _supabaseService.client.from('favorites').delete().match({
          'user_id': userId,
          'car_id': car.id,
        });
        favorites.removeWhere((c) => c.id == car.id);
      } else {
        await _supabaseService.client.from('favorites').insert({
          'user_id': userId,
          'car_id': car.id, // Only insert PKs
        });
        favorites.add(car);
      }
    } catch (e) {
      Get.snackbar("Error", "Could not update favorite");
    }
  }

  bool isFavorite(String carId) {
    return favorites.any((c) => c.id == carId);
  }
}
