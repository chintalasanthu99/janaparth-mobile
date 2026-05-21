import 'dart:async';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/di/service_locator.dart';
import '../../../../app/router/app_routes.dart';

import '../../../../core/storage/secure_storage_service.dart';


import '../widgets/splash_logo.dart';
import '../../../../core/constants/storage_keys.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({
    super.key,
  });

  @override
  State<SplashPage> createState() =>
      _SplashPageState();
}

class _SplashPageState
    extends State<SplashPage> {

  // static const String
  // onboardingCompletedKey =
  //     'onboarding_completed';

  @override
  void initState() {
    super.initState();

    _navigate();
  }
Future<void> _navigate() async {

  await Future.delayed(
    const Duration(seconds: 2),
  );

  if (!mounted) return;

  final secureStorage =
      sl<SecureStorageService>();

  /// CHECK TOKEN DIRECTLY
  final accessToken =
      await secureStorage.read(
    StorageKeys.accessToken,
  );

  if (!mounted) return;

  /// USER LOGGED IN
  if (accessToken != null &&
      accessToken.isNotEmpty) {

    context.go(
      AppRoutes.home,
    );

    return;
  }

  /// CHECK ONBOARDING
  final onboardingCompleted =
      await secureStorage.read(
    StorageKeys.onboardingCompleted,
  );

  if (!mounted) return;

  if (onboardingCompleted ==
      'true') {

    context.go(
      AppRoutes.login,
    );

  } else {

    context.go(
      AppRoutes.onboarding,
    );
  }
}
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding:
            const EdgeInsets.symmetric(
              horizontal: 24,
            ),
            child:
            const SplashLogo(),
          ),
        ),
      ),
    );
  }
}