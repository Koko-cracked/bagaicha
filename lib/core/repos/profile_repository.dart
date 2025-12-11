import 'package:supabase_flutter/supabase_flutter.dart';

class ProfileRepository {
  final SupabaseClient _supabase;

  ProfileRepository(this._supabase);

  // Fetch user profile
  Future<Map<String, dynamic>?> getProfile() async {
    final user = _supabase.auth.currentUser;
    if (user == null) return null;

    final res = await _supabase
        .from('profiles')
        .select()
        .eq('id', user.id)
        .maybeSingle();

    return res;
  }

  // Update user profile
  Future<void> updateProfile({
    required String fullName,
    required String phone,
    required String address,
  }) async {
    final user = _supabase.auth.currentUser;
    if (user == null) throw Exception("User not logged in");

    await _supabase
        .from("profiles")
        .update({"full_name": fullName, "phone": phone, "address": address})
        .eq("id", user.id);
  }
}
