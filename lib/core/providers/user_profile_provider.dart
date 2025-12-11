import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'profile_repository_provider.dart';

final userProfileProvider = FutureProvider<Map<String, dynamic>?>((ref) async {
  final repo = ref.read(profileRepositoryProvider);
  return repo.getProfile();
});
