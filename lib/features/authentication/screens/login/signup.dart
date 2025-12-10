import 'package:bagaicha/common/styles/spacing_styles.dart';
import 'package:bagaicha/core/providers/auth_notifier.dart';
import 'package:bagaicha/features/authentication/screens/login/widgets/signup_widgets.dart';
import 'package:bagaicha/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SignupPage extends ConsumerStatefulWidget {
  const SignupPage({super.key});

  @override
  ConsumerState<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends ConsumerState<SignupPage> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final phoneController = TextEditingController();
  final addressController = TextEditingController();

  bool showPassword = false;
  bool showConfirmPassword = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    phoneController.dispose();
    addressController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!formKey.currentState!.validate()) return;

    await ref
        .read(authProvider.notifier)
        .signup(
          name: nameController.text.trim(),
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
          phone: phoneController.text.trim(),
          address: addressController.text.trim(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    ref.listen(authProvider, (previous, next) {
      next.when(
        data: (_) {
          // Signup success
          HelperFunctions.showSnackBar(
            context,
            message: "Signup Successfull, Please log in.",
          );
          Navigator.pushReplacementNamed(
            context,
            '/login',
          ); // go back to login page
        },
        loading: () {
          // optional: show loading overlay (not required now)
        },
        error: (err, _) {
          HelperFunctions.showSnackBar(context, message: err.toString());
        },
      );
    });

    return Scaffold(
      appBar: AppBar(title: const Text("Create Account")),
      body: SingleChildScrollView(
        child: Padding(
          padding: SpacingStyles.paddingWithAppBarHeight,
          child: SignupForm(
            formKey: formKey,
            nameController: nameController,
            emailController: emailController,
            passwordController: passwordController,
            confirmPasswordController: confirmPasswordController,
            phoneController: phoneController,
            addressController: addressController,
            showPassword: showPassword,
            showConfirmPassword: showConfirmPassword,
            toggleShowPassword: () {
              setState(() => showPassword = !showPassword);
            },
            toggleShowConfirmPassword: () {
              setState(() => showConfirmPassword = !showConfirmPassword);
            },
            isLoading: authState.isLoading,
            onSubmit: _submit,
          ),
        ),
      ),
    );
  }
}
