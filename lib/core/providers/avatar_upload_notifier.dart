import 'dart:io';
import 'package:bagaicha/core/providers/profile_repository_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'avatar_upload_notifier.g.dart';

@riverpod
class AvatarUploadNotifier extends _$AvatarUploadNotifier {
  @override
  Future<void> build() {
    // Initialization logic here (if needed)
    return Future.value();
  }

  Future<void> upload(File file) async {
    state = const AsyncLoading();

    try {
      final repo = ref.read(profileRepositoryProvider);
      await repo.uploadAvatar(file);
      state = const AsyncData(null);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }
}
