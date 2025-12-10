// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_state_listener_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AuthStateListener)
const authStateListenerProvider = AuthStateListenerProvider._();

final class AuthStateListenerProvider
    extends $NotifierProvider<AuthStateListener, void> {
  const AuthStateListenerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authStateListenerProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authStateListenerHash();

  @$internal
  @override
  AuthStateListener create() => AuthStateListener();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(void value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<void>(value),
    );
  }
}

String _$authStateListenerHash() => r'fcdc673a7d9979e82aaf3c28644ee56471067892';

abstract class _$AuthStateListener extends $Notifier<void> {
  void build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<void, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<void, void>,
              void,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}
