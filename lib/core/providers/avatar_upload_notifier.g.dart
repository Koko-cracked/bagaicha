// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'avatar_upload_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AvatarUploadNotifier)
const avatarUploadProvider = AvatarUploadNotifierProvider._();

final class AvatarUploadNotifierProvider
    extends $AsyncNotifierProvider<AvatarUploadNotifier, void> {
  const AvatarUploadNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'avatarUploadProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$avatarUploadNotifierHash();

  @$internal
  @override
  AvatarUploadNotifier create() => AvatarUploadNotifier();
}

String _$avatarUploadNotifierHash() =>
    r'78a17db07a581d794d6111bd4a2d5500b3887659';

abstract class _$AvatarUploadNotifier extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  void runBuild() {
    build();
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    element.handleValue(ref, null);
  }
}
