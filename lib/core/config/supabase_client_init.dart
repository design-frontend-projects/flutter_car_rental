import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseClientInit {
  static supabaseInit() async {
    return await Supabase.initialize(
      url: 'ttps://nclhwdnpajprkugcynfu.supabase.co',
      anonKey:
          'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5jbGh3ZG5wYWpwcmt1Z2N5bmZ1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjYxNjYzMTYsImV4cCI6MjA4MTc0MjMxNn0.sqGcDkk2m5z0M_Cf5ggheHExcSaTePgjq2E59uTyKD4',
    );
  }

  static Supabase supabaseInstance() {
    return Supabase.instance;
  }
}
