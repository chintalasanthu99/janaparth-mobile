import 'package:academy/core/storage/secure_storage_service.dart';
import 'package:academy/features/auth/presentation/pages/phone_login_page.dart';
import 'package:academy/features/profile/presentation/pages/faq_page.dart';
import 'package:academy/features/profile/presentation/pages/notifications_page.dart';
import 'package:academy/features/profile/presentation/pages/privacy_policy_page.dart';
import 'package:academy/features/profile/presentation/pages/terms_conditions_page.dart';
import 'package:academy/features/profile/presentation/pages/transactions_page.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/service_locator.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../bloc/profile_bloc.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';

import '../widgets/profile_header_card.dart';
import '../widgets/profile_menu_tile.dart';
import 'edit_profile_page.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({required this.onNavigateToCourses, super.key});

  final VoidCallback onNavigateToCourses;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ProfileBloc>()..add(const LoadProfileEvent()),

      child: BlocConsumer<ProfileBloc, ProfileState>(
        listener: (context, state) async {
          if (state.status == ProfileStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: AppColors.error,

                content: Text(state.errorMessage ?? 'Something went wrong'),
              ),
            );
          }
        },

        builder: (context, state) {
          if (state.status == ProfileStatus.loading && state.profile == null) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          final profile = state.profile;

          return Scaffold(
            backgroundColor: AppColors.background,

            body: SafeArea(
              child: RefreshIndicator(
                color: AppColors.primary,

                onRefresh: () async {
                  context.read<ProfileBloc>().add(const RefreshProfileEvent());
                },

                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),

                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,

                    vertical: AppSpacing.xl,
                  ),

                  children: [
                    /// HEADER
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Text(
                          'Profile',

                          style: AppTextStyles.heading2.copyWith(fontSize: 32),
                        ),

                        Container(
                          height: 44,
                          width: 44,

                          decoration: BoxDecoration(
                            color: AppColors.surface,

                            borderRadius: BorderRadius.circular(14),

                            border: Border.all(color: AppColors.border),
                          ),

                          child: IconButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => BlocProvider.value(
                                    value: context.read<ProfileBloc>(),

                                    child: const EditProfilePage(),
                                  ),
                                ),
                              );
                            },

                            icon: const Icon(Icons.edit_outlined, size: 20),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: AppSpacing.xl),

                    /// PROFILE CARD
                    ProfileHeaderCard(profile: profile),

                    const SizedBox(height: AppSpacing.xl),

                    /// MENU CONTAINER
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.surface,

                        borderRadius: BorderRadius.circular(24),

                        border: Border.all(color: AppColors.border),
                      ),

                      child: Column(
                        children: [
                          ProfileMenuTile(
                            icon: Icons.menu_book_outlined,

                            title: 'My Courses',

                            onTap: onNavigateToCourses,
                          ),

                          _divider(),

                          ProfileMenuTile(
                            icon: Icons.payments_outlined,

                            title: 'Transactions',

                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const TransactionsPage(),
                                ),
                              );
                            },
                          ),
                          _divider(),

                          ProfileMenuTile(
                            icon: Icons.notifications_none_rounded,

                            title: 'Notifications',

                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const NotificationsPage(),
                                ),
                              );
                            },
                          ),

                          _divider(),
                          ProfileMenuTile(
                            icon: Icons.help_outline_rounded,

                            title: 'FAQs',

                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const FaqPage(),
                                ),
                              );
                            },
                          ),

                          _divider(),

                          ProfileMenuTile(
                            icon: Icons.privacy_tip_outlined,

                            title: 'Privacy Policy',

                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const PrivacyPolicyPage(),
                                ),
                              );
                            },
                          ),

                          _divider(),

                          ProfileMenuTile(
                            icon: Icons.description_outlined,

                            title: 'Terms & Conditions',

                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const TermsConditionsPage(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xxl),

                    /// LOGOUT
                    GestureDetector(
                      onTap: () async {
                        await sl<SecureStorageService>().clear();

                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (_) => const PhoneLoginPage(),
                          ),
                          (route) => false,
                        );
                      },

                      child: Container(
                        height: 58,

                      
                        child: Center(
                          child: Text(
                            'Logout',

                            style: AppTextStyles.title.copyWith(
                              color: AppColors.error,

                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: AppSpacing.xxl),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _divider() {
    return Divider(
      height: 1,

      thickness: 1,

      color: AppColors.divider.withValues(alpha: 0.6),

      indent: 20,

      endIndent: 20,
    );
  }
}
