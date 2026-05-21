import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/app_routes.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../data/models/course_query_params.dart';
import '../../data/models/home_category_model.dart';

class CategorySection
    extends StatelessWidget {

  const CategorySection({
    required this.categories,
    super.key,
  });

  final List<HomeCategoryModel>
      categories;

  @override
  Widget build(BuildContext context) {

    return SizedBox(
      height: 108,

      child: ListView.separated(
        padding:
            const EdgeInsets.symmetric(
          horizontal:
              AppSpacing.lg,
        ),

        scrollDirection:
            Axis.horizontal,

        itemCount:
            categories.length,

        separatorBuilder:
            (_, __) =>
                const SizedBox(
          width: 14,
        ),

        itemBuilder:
            (context, index) {

          final category =
              categories[index];

          return GestureDetector(
            onTap: () {

              context.push(
                AppRoutes.search,

                extra:
                    CourseQueryParams(
                  categoryId:
                      category.id,
                ),
              );
            },

            child: Column(
              children: [

                Container(
                  width: 68,
                  height: 68,

                  decoration:
                      BoxDecoration(
                    color:
                        Colors.white,

                    borderRadius:
                        BorderRadius
                            .circular(
                      18,
                    ),

                    border: Border.all(
                      color: Colors
                          .grey
                          .shade200,
                    ),
                  ),

                  child:
                      category.imageUrl !=
                                  null &&
                              category
                                  .imageUrl!
                                  .isNotEmpty
                          ? ClipRRect(
                              borderRadius:
                                  BorderRadius
                                      .circular(
                                18,
                              ),

                              child:
                                  Image.network(
                                category
                                    .imageUrl!,

                                fit:
                                    BoxFit
                                        .cover,

                                errorBuilder:
                                    (
                                  context,
                                  error,
                                  stackTrace,
                                ) {

                                  return const Icon(
                                    Icons
                                        .school_rounded,
                                  );
                                },
                              ),
                            )
                          : const Icon(
                              Icons
                                  .school_rounded,
                            ),
                ),

                const SizedBox(
                  height: 8,
                ),

                SizedBox(
                  width: 72,

                  child: Text(
                    category.name,

                    maxLines: 1,

                    overflow:
                        TextOverflow
                            .ellipsis,

                    textAlign:
                        TextAlign
                            .center,

                    style:
                        AppTextStyles
                            .bodyMedium
                            .copyWith(
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}