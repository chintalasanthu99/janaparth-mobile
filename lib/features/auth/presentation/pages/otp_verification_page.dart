import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/widgets/primary_button.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';
import '../widgets/otp_input_field.dart';

class OtpVerificationPage
    extends StatefulWidget {
  const OtpVerificationPage({
    super.key,
  });

  @override
  State<OtpVerificationPage>
  createState() =>
      _OtpVerificationPageState();
}

class _OtpVerificationPageState
    extends State<OtpVerificationPage> {

  final TextEditingController
  _otpController =
  TextEditingController();

  Timer? _timer;

  int _remainingSeconds = 30;

  @override
  void initState() {
    super.initState();

    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();

    _remainingSeconds = 30;

    _timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (_remainingSeconds == 0) {
          timer.cancel();
        } else {
          setState(() {
            _remainingSeconds--;
          });
        }
      },
    );
  }

  void _onVerifyPressed() {
    final String otp =
    _otpController.text.trim();

    if (otp.length != 6) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Enter valid OTP',
          ),
        ),
      );

      return;
    }

    final String phoneNumber =
        context
            .read<AuthBloc>()
            .state
            .phoneNumber ??
            '';

    context.read<AuthBloc>().add(
      VerifyOtpEvent(
        phoneNumber:
        phoneNumber,
        otp: otp,
      ),
    );
  }

  void _onResendPressed() {
    final String phoneNumber =
        context
            .read<AuthBloc>()
            .state
            .phoneNumber ??
            '';

    context.read<AuthBloc>().add(
      SendOtpEvent(
        phoneNumber:
        phoneNumber,
      ),
    );

    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();

    _otpController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<
        AuthBloc,
        AuthState>(
      listener: (context, state) {
        if (state.status ==
            AuthStatus.authenticated) {
          context.go(
            AppRoutes.home,
          );
        }

        if (state.status ==
            AuthStatus.error) {
          ScaffoldMessenger.of(context)
              .showSnackBar(
            SnackBar(
              content: Text(
                state.errorMessage ??
                    'Verification failed',
              ),
            ),
          );
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding:
            const EdgeInsets.all(
              AppSpacing.lg,
            ),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                const Spacer(),
                Text(
                  'OTP Verification',
                  style:
                  AppTextStyles
                      .heading1,
                ),
                const SizedBox(
                  height:
                  AppSpacing.md,
                ),
                Text(
                  'Enter the OTP sent to your mobile number.',
                  style:
                  AppTextStyles
                      .bodyMedium,
                ),
                const SizedBox(
                  height:
                  AppSpacing.xxl,
                ),
                OtpInputField(
                  controller:
                  _otpController,
                ),
                const SizedBox(
                  height:
                  AppSpacing.lg,
                ),
                Center(
                  child:
                  _remainingSeconds >
                      0
                      ? Text(
                    'Resend OTP in $_remainingSeconds sec',
                  )
                      : TextButton(
                    onPressed:
                    _onResendPressed,
                    child:
                    const Text(
                      'Resend OTP',
                    ),
                  ),
                ),
                const SizedBox(
                  height:
                  AppSpacing.xl,
                ),
                BlocBuilder<
                    AuthBloc,
                    AuthState>(
                  builder:
                      (context, state) {
                    final bool
                    isLoading =
                        state.status ==
                            AuthStatus
                                .loading;

                    return PrimaryButton(
                      title:
                      'Verify OTP',
                      isLoading:
                      isLoading,
                      onPressed:
                      _onVerifyPressed,
                    );
                  },
                ),
                const Spacer(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}