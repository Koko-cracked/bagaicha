import 'package:bagaicha/core/router/app_router.dart';
import 'package:bagaicha/features/authentication/screens/login/auth_gate.dart';
import 'package:flutter/material.dart';
import 'utils/theme/theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Koseli',
      themeMode: ThemeMode.system,

      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: AuthGate(),
      debugShowCheckedModeBanner: false,
      onGenerateRoute: AppRouter.generateRoute,
      initialRoute: '/',
    );
  }
}
/*ThemeData(
        // Color Scheme
        primaryColor: AppStyles.primaryColor,

        // Font
        fontFamily: 'Inter',

        // Text Theme
        textTheme: TextTheme(
          displayLarge: AppStyles.headlineLarge,
          displayMedium: AppStyles.headlineMedium,
          displaySmall: AppStyles.titleMedium,
          bodyLarge: AppStyles.bodyLarge,
          bodyMedium: AppStyles.bodyMedium,
        ),

        // App Bar Theme
        appBarTheme: AppBarTheme(
          backgroundColor: AppStyles.backgroundColor,
          foregroundColor: AppStyles.textColor,
          elevation: 0,
          iconTheme: IconThemeData(color: AppStyles.textColor),
        ),

        // Bottom Navigation Bar Theme
        bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: Colors.white,
          selectedItemColor: AppStyles.primaryColor,
          unselectedItemColor: AppStyles.lightTextColor,
          type: BottomNavigationBarType.fixed,
        ),
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.pink)
            .copyWith(
              secondary: AppStyles.secondaryColor,
              background: AppStyles.backgroundColor,
            ),
      ),*/