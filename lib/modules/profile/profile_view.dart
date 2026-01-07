import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_car_rental/core/services/supabase_service.dart';
import 'package:flutter_car_rental/routes/app_routes.dart'; // For routes

class ProfileController extends GetxController {
  final SupabaseService _supabaseService = Get.find();
  final RxList<Map<String, dynamic>> salesHistory =
      <Map<String, dynamic>>[].obs;
  final RxBool isLoading = true.obs;

  // User info
  final RxString userEmail = "".obs;

  @override
  void onInit() {
    super.onInit();
    final user = _supabaseService.client.auth.currentUser;
    userEmail.value = user?.email ?? "Guest User";
    fetchSalesHistory();
  }

  Future<void> fetchSalesHistory() async {
    final userId = _supabaseService.client.auth.currentUser?.id;
    if (userId == null) {
      isLoading.value = false;
      return;
    }

    try {
      final response = await _supabaseService.client
          .from('sales')
          .select('*, cars(*)')
          .eq('user_id', userId)
          .order('sale_date', ascending: false);

      final data = response as List;
      salesHistory.value = data.cast<Map<String, dynamic>>();
    } catch (e) {
      Get.snackbar("Error", "Failed to fetch history");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signOut() async {
    await _supabaseService.client.auth.signOut();
    Get.offAllNamed(Routes.HOME); // Or Login page if we had one separate
  }
}

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(ProfileController());

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.all(20),
            color: Theme.of(context).primaryColor.withOpacity(0.1),
            child: Row(
              children: [
                const CircleAvatar(
                  radius: 40,
                  child: Icon(Icons.person, size: 40),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(
                        () => Text(
                          controller.userEmail.value,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text("Member since 2023"),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Obx(() {
              if (controller.isLoading.value)
                return const Center(child: CircularProgressIndicator());
              if (controller.salesHistory.isEmpty)
                return const Center(child: Text("No purchase history"));

              return ListView.builder(
                itemCount: controller.salesHistory.length,
                itemBuilder: (context, index) {
                  final sale = controller.salesHistory[index];
                  final carData = sale['cars']; // joined data
                  final carName = carData != null
                      ? "${carData['make_id'] ?? ''} ${carData['model_id'] ?? ''}"
                      : "Unknown Car";
                  final price = sale['price'];
                  final date = sale['sale_date'];

                  return ListTile(
                    leading: const Icon(Icons.receipt_long),
                    title: Text("Purchased: $carName"),
                    subtitle: Text("Date: $date"),
                    trailing: Text(
                      "\$$price",
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  );
                },
              );
            }),
          ),

          Padding(
            padding: const EdgeInsets.all(16.0),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text("Sign Out"),
                onPressed: controller.signOut,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
