import 'package:bagaicha/core/providers/profile_repository_provider.dart';
import 'package:bagaicha/core/providers/user_profile_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class UserProfile extends ConsumerStatefulWidget {
  const UserProfile({super.key});

  @override
  UserProfileState createState() => UserProfileState();
}

class UserProfileState extends ConsumerState<UserProfile> {
  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(userProfileProvider);
    final profileRepo = ref.read(profileRepositoryProvider);

    return Scaffold(
      appBar: AppBar(title: Text("Your Profile")),
      body: profileAsync.when(
        loading: () => Center(child: CircularProgressIndicator()),
        error: (err, st) => Center(child: Text("Error: $err")),
        data: (profile) {
          if (profile == null) {
            return Center(child: Text("Profile not found"));
          }

          final nameController = TextEditingController(
            text: profile["full_name"],
          );
          final phoneController = TextEditingController(text: profile["phone"]);
          final addressController = TextEditingController(
            text: profile["address"],
          );

          return Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: InputDecoration(labelText: "Full Name"),
                ),
                SizedBox(height: 12),
                TextField(
                  controller: phoneController,
                  decoration: InputDecoration(labelText: "Phone"),
                ),
                SizedBox(height: 12),
                TextField(
                  controller: addressController,
                  decoration: InputDecoration(labelText: "Address"),
                ),
                SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () async {
                    await profileRepo.updateProfile(
                      fullName: nameController.text,
                      phone: phoneController.text,
                      address: addressController.text,
                    );

                    // Refresh provider after saving
                    ref.invalidate(userProfileProvider);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Profile updated successfully")),
                    );
                  },
                  child: Text("Save Changes"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
