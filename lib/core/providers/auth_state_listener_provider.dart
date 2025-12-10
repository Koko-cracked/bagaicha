import 'package:bagaicha/core/providers/auth_state_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

part 'auth_state_listener_provider.g.dart';

@riverpod
class AuthStateListener extends _$AuthStateListener {
  @override
  void build() {
    // Start listening immediately when the provider is created
    ref.listen(authStateProvider, (previous, next) async {
      final event = next.value?.event;
      final session = next.value?.session;

      if (event == AuthChangeEvent.signedIn && session != null) {
        final user = session.user;

        final meta = user.userMetadata ?? {};

        // Insert / update profile
        await Supabase.instance.client.from('profiles').upsert({
          'id': user.id,
          'full_name': meta['name'],
          'phone': meta['phone'],
          'address': meta['address'],
        });
      }
    });
  }
}
