import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_car_rental/modules/dashboard/dashboard_controller.dart';
import 'package:flutter_car_rental/modules/home/home_view.dart';
// Placeholders for other views
import 'package:flutter_car_rental/modules/favorites/favorites_view.dart';
import 'package:flutter_car_rental/modules/profile/profile_view.dart';
import 'package:flutter_car_rental/modules/installment/installment_view.dart';
import 'package:flutter_car_rental/modules/settings/settings_view.dart';

class DashboardView extends GetView<DashboardController> {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.tabIndex.value,
          children: [
            const HomeView(),
            const SettingsView(),
            const FavoritesView(),
            const InstallmentView(),
            const ProfileView(),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          type: BottomNavigationBarType.fixed, // Needed for 5 items
          onTap: controller.changeTabIndex,
          currentIndex: controller.tabIndex.value,
          showSelectedLabels: true,
          showUnselectedLabels: true,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings_outlined),
              activeIcon: Icon(Icons.settings),
              label: 'Settings',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite_outline),
              activeIcon: Icon(Icons.favorite),
              label: 'Favorites',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.credit_card_outlined),
              activeIcon: Icon(Icons.credit_card),
              label: 'Installment',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
