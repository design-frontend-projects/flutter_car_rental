import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_car_rental/modules/settings/about_view.dart';
import 'package:flutter_car_rental/modules/settings/contact_view.dart';
import 'package:flutter_car_rental/modules/settings/terms_view.dart';
import 'package:flutter_car_rental/core/services/supabase_service.dart';
import 'package:flutter_car_rental/routes/app_routes.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: ListView(
        children: [
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text("About Us"),
            onTap: () => Get.to(() => const AboutUsView()),
          ),
          ListTile(
            leading: const Icon(Icons.contact_mail),
            title: const Text("Contact Us"),
            onTap: () => Get.to(() => const ContactUsView()),
          ),
          ListTile(
            leading: const Icon(Icons.description),
            title: const Text("Terms & Conditions"),
            onTap: () => Get.to(() => const TermsView()),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text("Logout", style: TextStyle(color: Colors.red)),
            onTap: () async {
              await Get.find<SupabaseService>().client.auth.signOut();
              Get.offAllNamed(Routes.LOGIN);
            },
          ),
        ],
      ),
    );
  }
}
