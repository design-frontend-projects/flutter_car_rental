import 'package:get/get.dart';
import 'package:flutter_car_rental/routes/app_routes.dart';
import 'package:flutter_car_rental/modules/dashboard/dashboard_view.dart';
import 'package:flutter_car_rental/modules/dashboard/dashboard_binding.dart';
import 'package:flutter_car_rental/modules/details/details_view.dart';
import 'package:flutter_car_rental/modules/details/details_binding.dart';
import 'package:flutter_car_rental/modules/showroom/showroom_view.dart';
import 'package:flutter_car_rental/modules/showroom/showroom_details_view.dart';
import 'package:flutter_car_rental/modules/details/purchase_view.dart';
import 'package:flutter_car_rental/modules/auth/login_view.dart';
import 'package:flutter_car_rental/modules/auth/otp_view.dart';
import 'package:flutter_car_rental/core/middleware/auth_middleware.dart';
import 'package:flutter_car_rental/modules/showroom/showroom_controller.dart';
import 'package:flutter_car_rental/modules/showroom/showroom_details_controller.dart';
import 'package:flutter_car_rental/modules/details/purchase_controller.dart';

class AppPages {
  static const INITIAL = Routes.LOGIN;

  static final routes = [
    GetPage(
      name: Routes.HOME,
      page: () => const DashboardView(),
      binding: DashboardBinding(),
      middlewares: [AuthGuard()],
    ),
    GetPage(
      name: Routes.LOGIN,
      page: () => const LoginView(),
      middlewares: [GuestGuard()],
    ),
    GetPage(
      name: Routes.OTP,
      page: () => const OtpView(),
      middlewares: [GuestGuard()],
    ),
    GetPage(
      name: Routes.DETAILS,
      page: () => const DetailsView(),
      binding: DetailsBinding(),
      middlewares: [AuthGuard()],
    ),
    GetPage(
      name: Routes.SHOWROOM,
      page: () => const ShowroomView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ShowroomController>(() => ShowroomController());
      }),
      middlewares: [AuthGuard()],
    ),
    GetPage(
      name: Routes.SHOWROOM_DETAILS,
      page: () => const ShowroomDetailsView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<ShowroomDetailsController>(
          () => ShowroomDetailsController(),
        );
      }),
      middlewares: [AuthGuard()],
    ),
    GetPage(
      name: Routes.PURCHASE,
      page: () => const PurchaseView(),
      binding: BindingsBuilder(() {
        Get.lazyPut<PurchaseController>(() => PurchaseController());
      }),
      middlewares: [AuthGuard()],
    ),
  ];
}
