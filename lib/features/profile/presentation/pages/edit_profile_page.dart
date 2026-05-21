import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';

class EditProfilePage
    extends StatefulWidget {

  const EditProfilePage({
    super.key,
  });

  @override
  State<EditProfilePage>
  createState() =>
      _EditProfilePageState();
}

class _EditProfilePageState
    extends State<EditProfilePage> {

  final _formKey =
      GlobalKey<FormState>();

  late final TextEditingController
      _nameController;

  late final TextEditingController
      _emailController;

  @override
  void initState() {

    super.initState();

    final profile =
        context
            .read<ProfileBloc>()
            .state
            .profile;

    _nameController =
        TextEditingController(
      text: profile?.name ?? '',
    );

    _emailController =
        TextEditingController(
      text:
          profile?.email ?? '',
    );
  }

  @override
  void dispose() {

    _nameController.dispose();

    _emailController.dispose();

    super.dispose();
  }

  void _submit() {

    if (!(_formKey.currentState
            ?.validate() ??
        false)) {

      return;
    }

    context
        .read<ProfileBloc>()
        .add(
          UpdateProfileEvent(
            name:
                _nameController.text
                    .trim(),

            email:
                _emailController.text
                    .trim(),
          ),
        );
  }

  @override
  Widget build(BuildContext context) {

    return BlocListener<
        ProfileBloc,
        ProfileState>(
      listener: (
        context,
        state,
      ) {

        if (state.status ==
            ProfileStatus.success) {

          ScaffoldMessenger.of(
            context,
          ).showSnackBar(
            const SnackBar(
              content: Text(
                'Profile updated successfully',
              ),
            ),
          );

          Navigator.pop(
            context,
          );
        }

        if (state.status ==
            ProfileStatus.error) {

          ScaffoldMessenger.of(
            context,
          ).showSnackBar(
            SnackBar(
              backgroundColor:
                  AppColors.error,

              content: Text(
                state.errorMessage ??
                    'Something went wrong',
              ),
            ),
          );
        }
      },

      child: Scaffold(
        backgroundColor:
            AppColors.background,

        appBar: AppBar(
          elevation: 0,

          backgroundColor:
              AppColors
                  .background,

          title: Text(
            'Edit Profile',

            style:
                AppTextStyles
                    .title,
          ),
        ),

        body: SafeArea(
          child: SingleChildScrollView(
            padding:
                const EdgeInsets.all(
              AppSpacing.lg,
            ),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  /// PROFILE IMAGE
                  Center(
                    child: Stack(
                      children: [

                        Container(
                          height: 110,
                          width: 110,

                          decoration:
                              BoxDecoration(
                            color:
                                AppColors
                                    .primary
                                    .withValues(
                              alpha:
                                  0.12,
                            ),

                            shape:
                                BoxShape
                                    .circle,
                          ),

                          child: Center(
                            child: Text(
                              _nameController
                                      .text
                                      .isNotEmpty
                                  ? _nameController
                                      .text[0]
                                      .toUpperCase()
                                  : 'U',

                              style:
                                  AppTextStyles
                                      .heading1
                                      .copyWith(
                                color:
                                    AppColors
                                        .primary,
                              ),
                            ),
                          ),
                        ),

                        Positioned(
                          right: 0,
                          bottom: 0,

                          child:
                              GestureDetector(
                            onTap: () {},

                            child:
                                Container(
                              height:
                                  36,

                              width:
                                  36,

                              decoration:
                                  BoxDecoration(
                                color:
                                    AppColors
                                        .primary,

                                shape:
                                    BoxShape
                                        .circle,
                              ),

                              child:
                                  const Icon(
                                Icons
                                    .edit_rounded,

                                size:
                                    18,

                                color:
                                    Colors
                                        .white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(
                    height:
                        AppSpacing.xxl,
                  ),

                  /// NAME
                  Text(
                    'Full Name',

                    style:
                        AppTextStyles
                            .bodyLarge
                            .copyWith(
                      fontWeight:
                          FontWeight
                              .w600,
                    ),
                  ),

                  const SizedBox(
                    height:
                        AppSpacing.sm,
                  ),

                  TextFormField(
                    controller:
                        _nameController,

                    textInputAction:
                        TextInputAction
                            .next,

                    style:
                        AppTextStyles
                            .bodyLarge,

                    validator: (
                      value,
                    ) {

                      if (value ==
                              null ||
                          value
                              .trim()
                              .isEmpty) {

                        return 'Name is required';
                      }

                      return null;
                    },

                    decoration:
                        InputDecoration(
                      hintText:
                          'Enter your full name',

                      hintStyle:
                          AppTextStyles
                              .bodyMedium,
                    ),
                  ),

                  const SizedBox(
                    height:
                        AppSpacing.lg,
                  ),

                  /// EMAIL
                  Text(
                    'Email Address',

                    style:
                        AppTextStyles
                            .bodyLarge
                            .copyWith(
                      fontWeight:
                          FontWeight
                              .w600,
                    ),
                  ),

                  const SizedBox(
                    height:
                        AppSpacing.sm,
                  ),

                  TextFormField(
                    controller:
                        _emailController,

                    keyboardType:
                        TextInputType
                            .emailAddress,

                    style:
                        AppTextStyles
                            .bodyLarge,

                    validator: (
                      value,
                    ) {

                      if (value !=
                              null &&
                          value
                              .isNotEmpty &&
                          !value.contains(
                            '@',
                          )) {

                        return 'Enter valid email';
                      }

                      return null;
                    },

                    decoration:
                        InputDecoration(
                      hintText:
                          'Enter your email',

                      hintStyle:
                          AppTextStyles
                              .bodyMedium,
                    ),
                  ),

                  const SizedBox(
                    height:
                        AppSpacing.xxl,
                  ),

                  /// BUTTON
                  SizedBox(
                    width:
                        double.infinity,

                    height: 56,

                    child: ElevatedButton(
                      onPressed:
                          context
                                      .watch<
                                          ProfileBloc>()
                                      .state
                                      .status ==
                                  ProfileStatus
                                      .updating
                              ? null
                              : _submit,

                      style:
                          ElevatedButton
                              .styleFrom(
                        elevation: 0,

                        backgroundColor:
                            AppColors
                                .primary,

                        foregroundColor:
                            Colors.white,

                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                            18,
                          ),
                        ),
                      ),

                      child:
                          context
                                      .watch<
                                          ProfileBloc>()
                                      .state
                                      .status ==
                                  ProfileStatus
                                      .updating
                              ? const SizedBox(
                                  height:
                                      22,

                                  width:
                                      22,

                                  child:
                                      CircularProgressIndicator(
                                    strokeWidth:
                                        2,

                                    color:
                                        Colors.white,
                                  ),
                                )
                              : Text(
                                  'Save Changes',

                                  style:
                                      AppTextStyles
                                          .button,
                                ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}