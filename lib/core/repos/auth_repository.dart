import 'package:supabase_flutter/supabase_flutter.dart';

class AuthRepository {
  final SupabaseClient _supabase;

  AuthRepository(this._supabase);

  /// SIGNUP
  Future<AuthResponse> signUp({
    required String email,
    required String password,
    required String name,
    required String phone,
    required String address,
  }) async {
    final res = await _supabase.auth.signUp(
      email: email,
      password: password,
      data: {'name': name, 'phone': phone, 'address': address},
    );

    // If user was created (even with email confirmation ON)
    if (res.user != null) {
      // Insert into profiles table
      await _supabase.from('profiles').upsert({
        'id': res.user!.id,
        'name': name,
        'phone': phone,
        'address': address,
      });
    }

    return res;
  }

  /// LOGIN
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    final res = await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );

    // If using email verification in future:
    if (res.user != null && res.user!.emailConfirmedAt == null) {
      throw Exception("Please verify your email before signing in.");
    }

    return res;
  }

  /// LOGOUT
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  /// CURRENT SESSION
  Session? get session => _supabase.auth.currentSession;

  /// CURRENT USER
  User? get currentUser => _supabase.auth.currentUser;
}
