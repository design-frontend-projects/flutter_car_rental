import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_car_rental/core/models/car.dart';
import 'package:flutter_car_rental/core/services/supabase_service.dart';

class PurchaseController extends GetxController {
  final SupabaseService _supabaseService = Get.find();

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  late Car car;

  // Form Fields
  String name = '';
  String phone = '';
  String email = '';

  final RxBool isSubmitting = false.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments is Car) {
      car = Get.arguments as Car;
    }
  }

  Future<void> submitOrder() async {
    if (!formKey.currentState!.validate()) return;
    formKey.currentState!.save();

    isSubmitting.value = true;
    try {
      // 1. Mark car as sold
      await _supabaseService.client
          .from('cars')
          .update({'is_sold': true})
          .eq('id', car.id);

      // 2. Add to sales table (Assuming sales table exists properly)
      // We might need to handle user_id if auth is implemented, else maybe allow guest checkout or generate a temp ID
      // The schema says user_id is UUID NOT NULL. So we need a user ID.
      // If the user is logged in: _supabaseService.client.auth.currentUser?.id
      // If not, we might fail or need to create a guest user.
      // For this demo, assuming user is logged in OR we generate a dummy UUID if allowed (but schema had FK likely to users if we did standard auth).
      // Let's assume we use the current user or a hardcoded one for demo if not logged in (which is bad practice but fixes the crash).
      // Better: Check auth.

      final userId = _supabaseService.client.auth.currentUser?.id;
      if (userId == null) {
        Get.snackbar("Error", "You must be logged in to purchase");
        return;
      }

      await _supabaseService.client.from('sales').insert({
        'car_id': car.id,
        'user_id': userId,
        'price': car.price,
        'buyer_name': name,
        'buyer_phone': phone,
        'buyer_email': email,
      });

      Get.back();
      Get.snackbar("Success", "Purchase successful! Enjoy your new ride.");

      // Refresh home/cars list if needed (Controller listening to changes might need manual update)
      // Get.find<HomeController>().fetchCars();
    } catch (e) {
      Get.snackbar("Error", "Purchase failed: $e");
    } finally {
      isSubmitting.value = false;
    }
  }
}
