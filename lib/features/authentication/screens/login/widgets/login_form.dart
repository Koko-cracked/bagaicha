import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:bagaicha/utils/constants/sizes.dart';
import 'package:bagaicha/utils/helpers/helper_functions.dart';

class LoginForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;

  final bool showPassword;

  final VoidCallback toggleShowPassword;

  final bool isLoading;
  final Future<void> Function() onSubmit;

  const LoginForm({
    super.key,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.showPassword,
    required this.toggleShowPassword,
    required this.isLoading,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          //Email
          TextFormField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: "Email",
              prefixIcon: Icon(Icons.mail),
            ),
            validator: HelperFunctions().emailValidator,
          ),

          const SizedBox(height: KSizes.spaceBtwSections),

          // Password
          TextFormField(
            controller: passwordController,
            obscureText: !showPassword,
            decoration: InputDecoration(
              labelText: "Password",
              prefixIcon: const Icon(Icons.lock),
              suffixIcon: IconButton(
                icon: Icon(showPassword ? Iconsax.eye : Iconsax.eye_slash),
                onPressed: toggleShowPassword,
              ),
            ),
            validator: HelperFunctions().passwordValidator,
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
                  : const Text("Log In"),
            ),
          ),

          const SizedBox(height: KSizes.xs),

          TextButton(
            onPressed: () => Navigator.pushNamed(context, '/signup'),
            child: const Text("Don't have an account? Sign up"),
          ),
        ],
      ),
    );
  }
}
