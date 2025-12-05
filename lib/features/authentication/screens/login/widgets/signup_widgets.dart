import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:bagaicha/utils/constants/sizes.dart';
import 'package:bagaicha/utils/helpers/helper_functions.dart';

class SignupForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final TextEditingController phoneController;
  final TextEditingController addressController;

  final bool showPassword;
  final bool showConfirmPassword;

  final VoidCallback toggleShowPassword;
  final VoidCallback toggleShowConfirmPassword;

  final bool isLoading;
  final Future<void> Function() onSubmit;

  const SignupForm({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmPasswordController,
    required this.phoneController,
    required this.addressController,
    required this.showPassword,
    required this.showConfirmPassword,
    required this.toggleShowPassword,
    required this.toggleShowConfirmPassword,
    required this.isLoading,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          // Name + Email
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: "Full Name",
                    prefixIcon: Icon(Icons.person),
                  ),
                  validator: HelperFunctions().requiredValidator,
                ),
              ),
              const SizedBox(width: KSizes.inputSpacing),
              Expanded(
                child: TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    prefixIcon: Icon(Icons.mail),
                  ),
                  validator: HelperFunctions().emailValidator,
                ),
              ),
            ],
          ),

          const SizedBox(height: KSizes.inputSpacing),

          // Password + Confirm
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: passwordController,
                  obscureText: !showPassword,
                  decoration: InputDecoration(
                    labelText: "Password",
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(
                        showPassword ? Iconsax.eye : Iconsax.eye_slash,
                      ),
                      onPressed: toggleShowPassword,
                    ),
                  ),
                  validator: HelperFunctions().passwordValidator,
                ),
              ),
              const SizedBox(width: KSizes.inputSpacing),
              Expanded(
                child: TextFormField(
                  controller: confirmPasswordController,
                  obscureText: !showConfirmPassword,
                  decoration: InputDecoration(
                    labelText: "Confirm Password",
                    prefixIcon: const Icon(Icons.lock),
                    suffixIcon: IconButton(
                      icon: Icon(
                        showConfirmPassword ? Iconsax.eye : Iconsax.eye_slash,
                      ),
                      onPressed: toggleShowConfirmPassword,
                    ),
                  ),
                  validator: (value) => HelperFunctions()
                      .confirmPasswordValidator(passwordController.text, value),
                ),
              ),
            ],
          ),

          const SizedBox(height: KSizes.inputSpacing),

          // Phone + Address
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: "Phone",
                    prefixIcon: Icon(Icons.phone),
                  ),
                  validator: HelperFunctions().requiredValidator,
                ),
              ),
              const SizedBox(width: KSizes.inputSpacing),
              Expanded(
                child: TextFormField(
                  controller: addressController,
                  decoration: const InputDecoration(
                    labelText: "Address",
                    prefixIcon: Icon(Icons.location_on),
                  ),
                  validator: HelperFunctions().requiredValidator,
                ),
              ),
            ],
          ),

          const SizedBox(height: KSizes.spaceBtwSections),

          // Sign up button
          SizedBox(
            width: double.infinity,
            height: 48,
            child: ElevatedButton(
              onPressed: isLoading ? null : onSubmit,
              child: isLoading
                  ? const CircularProgressIndicator.adaptive()
                  : const Text("Sign Up"),
            ),
          ),

          const SizedBox(height: KSizes.xs),

          TextButton(
            onPressed: () => Navigator.pushNamed(context, '/login'),
            child: const Text("Already have an account? Sign in"),
          ),
        ],
      ),
    );
  }
}
