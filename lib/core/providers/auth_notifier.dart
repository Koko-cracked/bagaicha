import 'package:bagaicha/core/providers/auth_repository_provider.dart';
import 'package:bagaicha/core/repos/auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
part 'auth_notifier.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  late final AuthRepository _repo;

  @override
  Future<void> build() async {
    _repo = ref.read(authRepositoryProvider);
  }

  Future<void> signup({
    required String name,
    required String email,
    required String password,
    required String phone,
    required String address,
  }) async {
    state = const AsyncLoading();

    try {
      final res = await _repo.signUp(
        name: name,
        email: email,
        password: password,
        phone: phone,
        address: address,
      );

      if (res.user == null) {
        state = AsyncError(
          "Signup successful. Please verify your email.",
          StackTrace.current,
        );
        return;
      }

      state = const AsyncData(null);
    } on AuthException catch (e) {
      state = AsyncError(_mapError(e.message), StackTrace.current);
    } catch (e) {
      state = AsyncError("Unexpected error occurred.", StackTrace.current);
    }
  }

  Future<void> signin({required String email, required String password}) async {
    state = const AsyncLoading();

    try {
      final res = await _repo.signIn(email: email, password: password);

      // If no error thrown → login was successful
      if (res.user != null) {
        state = const AsyncData(null);
      } else {
        // Edge case (rare)
        state = AsyncError(
          "Unexpected response. Please try again.",
          StackTrace.current,
        );
      }
    } on AuthException catch (e) {
      state = AsyncError(_mapError(e.message), StackTrace.current);
    } catch (e) {
      state = AsyncError("Unexpected error occurred.", StackTrace.current);
    }
  }

  String _mapError(String msg) {
    if (msg.contains("already registered")) {
      return "This email is already in use.";
    }
    if (msg.contains("Invalid login credentials")) {
      return "Incorrect email or password.";
    }
    if (msg.contains("Email not confirmed")) {
      return "Please verify your email.";
    }
    return msg;
  }
}
