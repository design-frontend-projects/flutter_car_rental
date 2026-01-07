import 'package:get/get.dart';
import 'package:flutter_car_rental/core/models/showroom.dart';
import 'package:flutter_car_rental/core/services/supabase_service.dart';

class ShowroomController extends GetxController {
  final SupabaseService _supabaseService = Get.find();
  final RxList<Showroom> showrooms = <Showroom>[].obs;
  final RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchShowrooms();
  }

  Future<void> fetchShowrooms() async {
    isLoading.value = true;
    try {
      final response = await _supabaseService.client.from('showrooms').select();
      final data = response as List;
      showrooms.value = data.map((e) => Showroom.fromJson(e)).toList();
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch showrooms: $e");
    } finally {
      isLoading.value = false;
    }
  }
}
