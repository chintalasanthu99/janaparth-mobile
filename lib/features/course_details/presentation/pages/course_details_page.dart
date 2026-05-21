import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/di/service_locator.dart';
import '../../../../app/router/app_routes.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../../purchase/presentation/bloc/purchase_bloc.dart';
import '../../../purchase/presentation/bloc/purchase_event.dart';
import '../../../purchase/presentation/bloc/purchase_state.dart';

import '../../../purchase/presentation/services/razorpay_service.dart';

import '../../data/models/content_model.dart';

import '../bloc/course_details_bloc.dart';
import '../bloc/course_details_event.dart';
import '../bloc/course_details_state.dart';

import '../widgets/course_action_bar.dart';
import '../widgets/course_banner.dart';
import '../widgets/course_content_section.dart';
import '../widgets/course_info_section.dart';

import '../../../purchase/presentation/widgets/purchase_summary_sheet.dart';

class CourseDetailsPage
    extends StatefulWidget {

  const CourseDetailsPage({
    required this.courseId,
    super.key,
  });

  final String courseId;

  @override
  State<CourseDetailsPage>
      createState() =>
          _CourseDetailsPageState();
}

class _CourseDetailsPageState
    extends State<CourseDetailsPage> {

  late final RazorpayService
      _razorpayService;

  @override
  void initState() {
    super.initState();

    _razorpayService =
        RazorpayService();
  }

  @override
  void dispose() {

    _razorpayService.dispose();

    super.dispose();
  }

  void _openLearning({
    required BuildContext context,
    required CourseDetailsState state,
    required String courseId,
    required String courseTitle,
    ContentModel? selectedContent,
  }) {

    if (state.contents.isEmpty) {
      return;
    }

    ContentModel? content =
        selectedContent;

    content ??=
        state.contents
            .expand(
              (section) =>
                  section.topics,
            )
            .expand(
              (topic) =>
                  topic.contents,
            )
            .cast<ContentModel?>()
            .firstWhere(
              (item) =>
                  item != null &&
                  (!item.isLocked ||
                      item.isDemo),
              orElse: () => null,
            );

    if (content == null) {
      return;
    }

    context.push(
      '${AppRoutes.learning}/$courseId',

      extra: {
        'content': content,
        'sections': state.contents,
        'courseTitle':
            courseTitle,
      },
    );
  }

  Future<void> _handlePurchase({
    required BuildContext context,
    required String courseId,
    required String courseTitle,
  }) async {

    final purchaseBloc =
        context.read<PurchaseBloc>();

    purchaseBloc.add(
      CreateOrderEvent(
        courseId: courseId,
      ),
    );

    await for (final state
        in purchaseBloc.stream) {

      if (state.status ==
          PurchaseStatus.orderCreated) {

        final order = state.order;

        if (order == null) {
          return;
        }

        _razorpayService.initialize(

          onPaymentSuccess: () {},

          onPaymentError:
              (message) {

            if (!mounted) {
              return;
            }

            ScaffoldMessenger.of(
              context,
            ).showSnackBar(
              SnackBar(
                content:
                    Text(message),
              ),
            );
          },

          onVerifyPayment:
              (
                paymentId,
                orderId,
                signature,
                payload,
              ) {

            purchaseBloc.add(
              VerifyPaymentEvent(
                providerOrderId:
                    orderId,

                providerPaymentId:
                    paymentId,

                signature:
                    signature,

                gatewayPayload:
                    payload,
              ),
            );
          },
        );

        _razorpayService
            .openCheckout(
          order: order,

          name:
              'Janaparth Academy',

          description:
              courseTitle,

          email: '',

          contact: '',
        );

        break;
      }

      if (state.status ==
          PurchaseStatus.error) {

        break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    return MultiBlocProvider(
      providers: [

        BlocProvider(
          create:
              (_) =>
          sl<CourseDetailsBloc>()
            ..add(
              LoadCourseDetailsEvent(
                courseId:
                    widget.courseId,
              ),
            ),
        ),

        BlocProvider(
          create:
              (_) =>
                  sl<PurchaseBloc>(),
        ),
      ],

      child:
          BlocBuilder<
              CourseDetailsBloc,
              CourseDetailsState>(
        builder: (context, state) {

          if (state.status ==
              CourseDetailsStatus
                  .loading) {

            return const Scaffold(
              backgroundColor:
                  AppColors
                      .background,

              body: Center(
                child:
                    CircularProgressIndicator(),
              ),
            );
          }

          if (state.status ==
              CourseDetailsStatus
                  .error) {

            return Scaffold(
              backgroundColor:
                  AppColors
                      .background,

              body: Center(
                child: Padding(
                  padding:
                      const EdgeInsets.all(
                    AppSpacing.lg,
                  ),

                  child: Text(
                    state.errorMessage ??
                        'Something went wrong',

                    textAlign:
                        TextAlign.center,

                    style:
                        AppTextStyles
                            .bodyMedium,
                  ),
                ),
              ),
            );
          }

          final course =
              state.course;

          if (course == null) {
            return const SizedBox();
          }

          return BlocConsumer<
              PurchaseBloc,
              PurchaseState>(
            listener:
                (
                  context,
                  purchaseState,
                ) {

              if (purchaseState
                      .status ==
                  PurchaseStatus
                      .success) {

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Course purchased successfully',
                    ),
                  ),
                );

                context
                    .read<
                        CourseDetailsBloc>()
                    .add(
                  LoadCourseDetailsEvent(
                    courseId:
                        widget.courseId,
                  ),
                );
              }

              if (purchaseState
                      .status ==
                  PurchaseStatus
                      .error) {

                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(
                  SnackBar(
                    content: Text(
                      purchaseState
                              .errorMessage ??
                          'Payment failed',
                    ),
                  ),
                );
              }
            },

            builder:
                (
                  context,
                  purchaseState,
                ) {

              return Scaffold(
                backgroundColor:
                    AppColors
                        .background,

                appBar: AppBar(
                  backgroundColor:
                      AppColors
                          .surface,

                  elevation: 0,

                  centerTitle: false,

                  titleSpacing: 0,

                  title: Text(
                    'Course Details',

                    style:
                        AppTextStyles
                            .title,
                  ),
                ),

                bottomNavigationBar:
                    CourseActionBar(
                  course: course,

                  isLoading:
                      purchaseState
                                  .status ==
                              PurchaseStatus
                                  .loading ||
                          purchaseState
                                  .status ==
                              PurchaseStatus
                                  .verifying,

                  onPressed: () {

                    if (course
                            .isFree ||
                        course
                            .isPurchased) {

                      _openLearning(
                        context:
                            context,

                        state: state,

                        courseId:
                            widget
                                .courseId,

                        courseTitle:
                            course.title,
                      );

                      return;
                    }

                    showModalBottomSheet(
  context: context,

  isScrollControlled: true,

  backgroundColor:
      Colors.transparent,

  builder: (_) {

    return PurchaseSummarySheet(
      course: course,

      onContinue: () {

        Navigator.pop(context);

        _handlePurchase(
          context: context,

          courseId:
              widget.courseId,

          courseTitle:
              course.title,
        );
      },
    );
  },
);
                  },
                ),

                body:
                    RefreshIndicator(
                  color:
                      AppColors
                          .primary,

                  onRefresh:
                      () async {

                    context
                        .read<
                            CourseDetailsBloc>()
                        .add(
                      LoadCourseDetailsEvent(
                        courseId:
                            widget
                                .courseId,
                      ),
                    );
                  },

                  child:
                      SingleChildScrollView(
                    physics:
                        const AlwaysScrollableScrollPhysics(),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        CourseBanner(
                          imageUrl:
                              course
                                  .bannerUrl ??
                              '',
                        ),

                        const SizedBox(
                          height:
                              AppSpacing
                                  .lg,
                        ),

                        CourseInfoSection(
                          course:
                              course,
                        ),

                        const SizedBox(
                          height:
                              AppSpacing
                                  .lg,
                        ),

                        if (state
                            .contents
                            .isNotEmpty)

                          CourseContentSection(
                            courseId:
                                widget
                                    .courseId,

                            courseTitle:
                                course
                                    .title,

                            contents:
                                state
                                    .contents,

                            onContentTap:
                                (
                                  content,
                                ) {

                              final canAccess =
                                  course
                                          .isPurchased ||
                                      course
                                          .isFree ||
                                      content
                                          .isDemo;

                              if (!canAccess) {

                                ScaffoldMessenger.of(
                                  context,
                                ).showSnackBar(
                                  const SnackBar(
                                    content:
                                        Text(
                                      'Purchase course to access content',
                                    ),
                                  ),
                                );

                                return;
                              }

                              _openLearning(
                                context:
                                    context,

                                state:
                                    state,

                                courseId:
                                    widget
                                        .courseId,

                                courseTitle:
                                    course
                                        .title,

                                selectedContent:
                                    content,
                              );
                            },
                          ),

                        const SizedBox(
                          height: 140,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}