import 'package:get/get.dart';
import 'package:flutter_car_rental/core/models/car.dart';
import 'package:flutter_car_rental/core/models/make.dart';
import 'package:flutter_car_rental/core/services/supabase_service.dart';

class HomeController extends GetxController {
  final SupabaseService _supabaseService = Get.find();

  final RxList<Car> cars = <Car>[].obs;
  final RxList<Make> makes = <Make>[].obs;
  final RxBool isLoading = true.obs;
  final RxString selectedMakeId = ''.obs;

  // Search query
  final RxString searchQuery = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchInitialData();
  }

  Future<void> fetchInitialData() async {
    isLoading.value = true;
    try {
      await Future.wait([fetchMakes(), fetchCars()]);
    } catch (e) {
      print('Error fetching data: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchMakes() async {
    final response = await _supabaseService.client.from('makes').select();
    final data = response as List;
    makes.value = data.map((e) => Make.fromJson(e)).toList();
  }

  Future<void> fetchCars() async {
    var query = _supabaseService.client
        .from('cars')
        .select('*, makes(*), models(*), showrooms(*)');

    if (selectedMakeId.isNotEmpty) {
      query = query.eq('make_id', selectedMakeId.value);
    }

    // Simple search (can be enhanced with full text search if enabled in DB)
    // For now, client side filtering or basic ILIKE if needed.

    final response = await query;
    final data = response as List;

    // Note: Joins in Supabase return nested objects. Our Car model needs to handle that or maps.
    // Since our Car model uses flat IDs, we might need to adjust or map manually if we want to show Names.
    // For now, let's just map the basic fields.
    cars.value = data.map((e) => Car.fromJson(e)).toList();

    if (searchQuery.isNotEmpty) {
      // Client side filtering for simplicity unless we set up FTS
      cars.value = cars.where((car) {
        // We'll need joined data to search by make name ideally
        return true; // Placeholder
      }).toList();
    }
  }

  void filterByMake(String makeId) {
    if (selectedMakeId.value == makeId) {
      selectedMakeId.value = '';
    } else {
      selectedMakeId.value = makeId;
    }
    fetchCars();
  }

  void updateSearch(String query) {
    searchQuery.value = query;
    fetchCars(); // Debounce this in real app
  }
}
