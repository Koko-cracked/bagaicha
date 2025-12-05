import 'package:bagaicha/common/styles/spacing_styles.dart';
import 'package:bagaicha/core/providers/auth_notifier.dart';
import 'package:bagaicha/features/authentication/screens/login/widgets/login_form.dart';
import 'package:bagaicha/utils/constants/image_strings.dart';
import 'package:bagaicha/utils/constants/sizes.dart';
import 'package:bagaicha/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => LoginPageState();
}

class LoginPageState extends ConsumerState<LoginPage> {
  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool showPassword = false;

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!formKey.currentState!.validate()) return;

    await ref
        .read(authProvider.notifier)
        .signin(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(authProvider, (previous, next) {
      next.when(
        data: (_) {
          // Signin success
          HelperFunctions.showSnackBar(context, message: "Welcome to Koseli");
          Navigator.pushReplacementNamed(context, '/main'); // go to main page
        },
        loading: () {
          // optional: show loading overlay (not required now)
        },
        error: (err, _) {
          HelperFunctions.showSnackBar(context, message: err.toString());
        },
      );
    });
    final authState = ref.watch(authProvider);
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: SpacingStyles.paddingWithAppBarHeight,
          child: Column(
            children: [
              Column(
                ///logo, title and subtitle
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image(height: 150, image: AssetImage(ImageStrings.logo)),
                  const SizedBox(height: KSizes.sm),
                  Text(
                    'Welcome Back',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: KSizes.sm),
                  Text(
                    'Sign in',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ],
              ),
              LoginForm(
                formKey: formKey,
                emailController: emailController,
                passwordController: passwordController,
                showPassword: showPassword,
                toggleShowPassword: () {
                  setState(() => showPassword = !showPassword);
                },
                isLoading: authState.isLoading,
                onSubmit: _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
