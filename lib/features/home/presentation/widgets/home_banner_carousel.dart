import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import '../../data/models/home_course_model.dart';

class HomeBannerCarousel
    extends StatefulWidget {

  const HomeBannerCarousel({
    required this.banners,
    super.key,
  });

  final List<HomeCourseModel> banners;

  @override
  State<HomeBannerCarousel>
      createState() =>
          _HomeBannerCarouselState();
}

class _HomeBannerCarouselState
    extends State<HomeBannerCarousel> {

  int _currentIndex = 0;

  final CarouselSliderController
      _controller =
      CarouselSliderController();

  @override
  Widget build(BuildContext context) {

    return Column(
      children: [

        CarouselSlider.builder(

          carouselController:
              _controller,

          itemCount:
              widget.banners.length,

          options: CarouselOptions(
            height: 160,
            viewportFraction: 1,
            autoPlay: false,

            onPageChanged:
                (index, reason) {

              setState(() {
                _currentIndex = index;
              });
            },
          ),

          itemBuilder:
              (
                context,
                index,
                realIndex,
              ) {

            final banner =
                widget.banners[index];

            return Container(
              margin:
                  const EdgeInsets
                      .symmetric(
                horizontal: 6,
              ),

              child: ClipRRect(
                borderRadius:
                    BorderRadius.circular(
                  20,
                ),

                child:
                    banner.bannerUrl !=
                                null &&
                            banner
                                .bannerUrl!
                                .isNotEmpty
                        ? Image.network(
                            banner.bannerUrl!,

                            fit: BoxFit.cover,

                            width:
                                double
                                    .infinity,

                            errorBuilder:
                                (
                                  context,
                                  error,
                                  stackTrace,
                                ) {

                              return _fallbackBanner(
                                banner,
                              );
                            },

                            loadingBuilder:
                                (
                                  context,
                                  child,
                                  progress,
                                ) {

                              if (progress ==
                                  null) {
                                return child;
                              }

                              return const Center(
                                child:
                                    CircularProgressIndicator(),
                              );
                            },
                          )
                        : _fallbackBanner(
                            banner,
                          ),
              ),
            );
          },
        ),

        const SizedBox(height: 12),

        Row(
          mainAxisAlignment:
              MainAxisAlignment.center,

          children:
              widget.banners
                  .asMap()
                  .entries
                  .map(
            (entry) {

              final isActive =
                  _currentIndex ==
                      entry.key;

              return AnimatedContainer(
                duration:
                    const Duration(
                  milliseconds: 250,
                ),

                margin:
                    const EdgeInsets
                        .symmetric(
                  horizontal: 4,
                ),

                width:
                    isActive
                        ? 22
                        : 8,

                height: 8,

                decoration:
                    BoxDecoration(
                  color:
                      isActive
                          ? const Color(
                              0xFF0D5C3B,
                            )
                          : Colors
                              .grey
                              .shade300,

                  borderRadius:
                      BorderRadius
                          .circular(
                    20,
                  ),
                ),
              );
            },
          ).toList(),
        ),
      ],
    );
  }

  Widget _fallbackBanner(
    HomeCourseModel banner,
  ) {

    return Container(
      decoration:
          const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color(0xFF0D5C3B),
            Color(0xFF1E8E5A),
          ],
        ),
      ),

      child: Center(
        child: Padding(
          padding:
              const EdgeInsets.all(16),

          child: Text(
            banner.title,

            textAlign:
                TextAlign.center,

            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}