import 'package:flutter/material.dart';

import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

class PdfViewerPage
    extends StatefulWidget {

  const PdfViewerPage({
    required this.title,
    required this.pdfUrl,
    super.key,
  });

  final String title;

  final String pdfUrl;

  @override
  State<PdfViewerPage>
      createState() =>
          _PdfViewerPageState();
}

class _PdfViewerPageState
    extends State<PdfViewerPage> {

  final PdfViewerController
      _controller =
          PdfViewerController();

  int _currentPage = 1;

  int _totalPages = 0;

  bool _loading = true;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          AppColors.background,

      appBar: AppBar(
        elevation: 0,

        centerTitle: false,

        backgroundColor:
            AppColors.surface,

        titleSpacing: 0,

        title: Column(
          crossAxisAlignment:
              CrossAxisAlignment
                  .start,

          children: [

            Text(
              widget.title,

              maxLines: 1,

              overflow:
                  TextOverflow
                      .ellipsis,

              style:
                  AppTextStyles
                      .title,
            ),

            if (!_loading)
              Text(
                'Page $_currentPage of $_totalPages',

                style:
                    AppTextStyles
                        .caption,
              ),
          ],
        ),

        actions: [

          Container(
            margin:
                const EdgeInsets.only(
              right: AppSpacing.md,
            ),

            decoration:
                BoxDecoration(
              color:
                  AppColors
                      .background,

              borderRadius:
                  BorderRadius.circular(
                14,
              ),
            ),

            child: IconButton(
              onPressed: () {

                _controller.jumpToPage(
                  1,
                );
              },

              icon: const Icon(
                Icons.home_rounded,
              ),
            ),
          ),
        ],
      ),

      body: Stack(
        children: [

          SfPdfViewer.network(
            widget.pdfUrl,

            controller:
                _controller,

            pageSpacing: 4,

            canShowScrollHead: true,

            canShowPaginationDialog:
                true,

            onDocumentLoaded:
                (details) {

              setState(() {

                _totalPages =
                    details
                        .document
                        .pages
                        .count;

                _loading = false;
              });
            },

            onPageChanged:
                (details) {

              setState(() {

                _currentPage =
                    details
                        .newPageNumber;
              });
            },

            onDocumentLoadFailed:
                (details) {

              ScaffoldMessenger.of(
                context,
              ).showSnackBar(
                SnackBar(
                  content: Text(
                    details.error,
                  ),
                ),
              );
            },
          ),

          if (_loading)
            Container(
              color:
                  AppColors
                      .background,

              child: Center(
                child: Column(
                  mainAxisSize:
                      MainAxisSize.min,

                  children: [

                    const CircularProgressIndicator(
                      color:
                          AppColors
                              .primary,
                    ),

                    const SizedBox(
                      height: 18,
                    ),

                    Text(
                      'Loading PDF...',

                      style:
                          AppTextStyles
                              .bodyMedium,
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}