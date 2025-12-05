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
    return _supabase.auth.signUp(
      email: email,
      password: password,
      data: {'name': name, 'phone': phone, 'address': address},
    );
  }

  /// LOGIN
  Future<AuthResponse> signIn({
    required String email,
    required String password,
  }) async {
    return _supabase.auth.signInWithPassword(email: email, password: password);
  }

  /// LOGOUT
  Future<void> signOut() async {
    _supabase.auth.signOut();
  }

  /// CURRENT SESSION
  Session? get session => _supabase.auth.currentSession;

  /// CURRENT USER
  User? get currentUser => _supabase.auth.currentUser;
}
