import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_car_rental/routes/app_routes.dart';

class AuthGuard extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final session = Supabase.instance.client.auth.currentSession;

    // If no session and trying to access something other than Login/OTP -> Redirect to Login
    if (session == null) {
      // Allow access to Login and OTP (if in middle of flow, usually managed by state, but let's be strict for initialization)
      // Actually OTP is protected by logic (needs email in controller), but route itself is public-ish?
      // Better: If no session, go to Login.
      return const RouteSettings(name: Routes.LOGIN);
    }

    // If has session, allow access.
    // Optionally: If has session and trying to go to LOGIN, redirect to HOME.
    return null;
  }
}

class GuestGuard extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final session = Supabase.instance.client.auth.currentSession;
    if (session != null) {
      return const RouteSettings(name: Routes.HOME);
    }
    return null;
  }
}
