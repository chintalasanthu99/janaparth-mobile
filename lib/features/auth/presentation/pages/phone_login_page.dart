import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/primary_button.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class PhoneLoginPage
    extends StatefulWidget {
  const PhoneLoginPage({
    super.key,
  });

  @override
  State<PhoneLoginPage> createState() =>
      _PhoneLoginPageState();
}

class _PhoneLoginPageState
    extends State<PhoneLoginPage> {

  final GlobalKey<FormState> _formKey =
  GlobalKey<FormState>();

  final TextEditingController
  _phoneController =
  TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();

    super.dispose();
  }

  void _onContinuePressed() {
    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    context.read<AuthBloc>().add(
      SendOtpEvent(
        phoneNumber:
        _phoneController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<
        AuthBloc,
        AuthState>(
      listener: (context, state) {
        if (state.status ==
            AuthStatus.otpSent) {
          context.go(
            AppRoutes.otp,
          );
        }

        if (state.status ==
            AuthStatus.error) {
          ScaffoldMessenger.of(context)
              .showSnackBar(
            SnackBar(
              content: Text(
                state.errorMessage ??
                    'Something went wrong',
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
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                  const Spacer(),
                  Text(
                    'Welcome to\nJanaparth Academy',
                    style:
                    AppTextStyles
                        .heading1,
                  ),
                  const SizedBox(
                    height:
                    AppSpacing.md,
                  ),
                  Text(
                    'Enter your mobile number to continue.',
                    style:
                    AppTextStyles
                        .bodyMedium,
                  ),
                  const SizedBox(
                    height:
                    AppSpacing.xxl,
                  ),
                  AppTextField(
                    controller:
                    _phoneController,
                    hintText:
                    'Enter mobile number',
                    keyboardType:
                    TextInputType
                        .phone,
                    validator:
                        (value) {
                      if (value ==
                          null ||
                          value
                              .isEmpty) {
                        return 'Mobile number is required';
                      }

                      if (value.length !=
                          10) {
                        return 'Enter valid mobile number';
                      }

                      return null;
                    },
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
                        'Continue',
                        isLoading:
                        isLoading,
                        onPressed:
                        _onContinuePressed,
                      );
                    },
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}