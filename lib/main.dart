import 'package:flutter/material.dart';
import 'package:flutter_car_rental/core/config/supabase_config.dart';
import 'package:flutter_car_rental/core/services/supabase_service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:get/get.dart';

import 'package:flutter_car_rental/routes/app_pages.dart';
import 'package:flutter_car_rental/core/config/app_theme.dart';
import 'package:flutter_car_rental/core/bindings/main_binding.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: SupabaseConfig.url,
    anonKey: SupabaseConfig.anonKey,
  );

  Get.put(SupabaseService());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Car Rental App',
      theme: AppTheme.lightTheme,
      initialBinding: MainBinding(),
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
    );
  }
}
