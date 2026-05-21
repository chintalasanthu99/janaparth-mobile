import 'package:flutter/material.dart';

import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

import '../../../../app/di/service_locator.dart';

import '../../../course_details/data/models/content_model.dart';
import '../../../course_details/data/models/section_model.dart';

import '../../../media/data/datasources/media_remote_data_source.dart';

import 'pdf_viewer_page.dart';
import 'video_player_page.dart';

import '../widgets/learning_tab_bar.dart';
import '../widgets/curriculum_tab.dart';
import '../widgets/about_course_tab.dart';
import '../widgets/resources_tab.dart';

class LearningPage extends StatefulWidget {
  const LearningPage({
    required this.courseId,
    required this.initialContent,
    required this.sections,
    required this.courseTitle,
    super.key,
  });

  final String courseId;

  final ContentModel initialContent;

  final List<SectionModel> sections;

  final String courseTitle;

  @override
  State<LearningPage> createState() =>
      _LearningPageState();
}

class _LearningPageState
    extends State<LearningPage>
    with SingleTickerProviderStateMixin {

  late ContentModel _selectedContent;

  late TabController _tabController;

  String? _pdfUrl;

  bool _loadingPdf = false;

  @override
  void initState() {
    super.initState();

    _selectedContent =
        widget.initialContent;



    _prepareContent();

    _tabController = TabController(
  length: 3,
  vsync: this,
);  
  }



  @override
void dispose() {

  _tabController.dispose();

  super.dispose();
}

  bool get _isVideo =>
      _selectedContent.type == 'VIDEO';

  bool get _isPdf =>
      _selectedContent.type == 'PDF';

  bool get _isTest =>
      _selectedContent.type == 'TEST';

  Future<void> _prepareContent() async {

    if (_isPdf &&
        _selectedContent.fileKey !=
            null) {

      setState(() {
        _loadingPdf = true;
      });

      try {

        final url =
            await sl<
                MediaRemoteDataSource>()
                .getSignedUrl(
          _selectedContent.fileKey!,
        );

        if (!mounted) {
          return;
        }

        setState(() {
          _pdfUrl = url;
        });

      } catch (_) {

      } finally {

        if (mounted) {

          setState(() {
            _loadingPdf = false;
          });
        }
      }
    }
  }

  Future<void> _selectContent(
    ContentModel content,
  ) async {

    if (content.isLocked &&
        !content.isDemo) {

      return;
    }

    setState(() {

      _selectedContent = content;

      _pdfUrl = null;
    });

    await _prepareContent();
  }

  void _openFullscreen() {

    /// VIDEO
    if (_isVideo &&
        _selectedContent.streamUrl !=
            null) {

      Navigator.push(
        context,
        MaterialPageRoute(
          builder:
              (_) => VideoPlayerPage(
            title:
                _selectedContent.title,

            videoUrl:
                _selectedContent
                    .streamUrl!,
          ),
        ),
      );

      return;
    }

    /// PDF
    if (_isPdf &&
        _pdfUrl != null) {

      Navigator.push(
        context,
        MaterialPageRoute(
          builder:
              (_) => PdfViewerPage(
            title:
                _selectedContent.title,

            pdfUrl: _pdfUrl!,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          AppColors.background,

      appBar: AppBar(
        titleSpacing: 0,
        centerTitle: false,

        title: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
              

          children: [

            Text(
              widget.courseTitle,

              maxLines: 1,

              overflow:
                  TextOverflow.ellipsis,

              style:
                  AppTextStyles.title,
            ),

            const SizedBox(height: 2),
          ],
        ),

        actions: [

          IconButton(
            onPressed: _openFullscreen,

            icon: const Icon(
              Icons.fullscreen_rounded,
            ),
          ),
        ],
      ),



      body: Column(
  children: [

    /// VIEWER
    _LearningViewer(
      isVideo: _isVideo,
      isPdf: _isPdf,
      isTest: _isTest,
      loadingPdf: _loadingPdf,
      pdfUrl: _pdfUrl,
      content: _selectedContent,
    ),

    /// LESSON HEADER
    Container(
      width: double.infinity,

     padding:
    const EdgeInsets.fromLTRB(
  AppSpacing.lg,
  AppSpacing.md,
  AppSpacing.lg,
  AppSpacing.md,
),

      decoration: const BoxDecoration(
        color: AppColors.surface,
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Row(
            children: [

              _typeChip(),

              const Spacer(),

              if (_selectedContent.isDemo)
                Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),

                  decoration: BoxDecoration(
                    color: AppColors.success
                        .withValues(
                      alpha: 0.12,
                    ),

                    borderRadius:
                        BorderRadius.circular(
                      50,
                    ),
                  ),

                  child: Text(
                    'FREE DEMO',

                    style:
                        AppTextStyles.caption
                            .copyWith(
                      color:
                          AppColors.success,

                      fontWeight:
                          FontWeight.w700,
                    ),
                  ),
                ),
            ],
          ),

        //  const SizedBox(height: 12),

      

        
        ],
      ),
    ),

    /// TAB BAR
    LearningTabBar(
      controller: _tabController,
    ),

    /// TAB CONTENT
    Expanded(
      child: TabBarView(
        controller: _tabController,

        children: [

          /// CURRICULUM
          CurriculumTab(
            sections: widget.sections,
            selectedContentId:
                _selectedContent.id,
            onSelectContent:
                _selectContent,
          ),

          /// ABOUT
          AboutCourseTab(
            courseTitle:
                widget.courseTitle,

            content:
                _selectedContent,
          ),

          /// RESOURCES
          ResourcesTab(
            content:
                _selectedContent,
          ),
        ],
      ),
    ),
  ],
),
    );
  }

  Widget _typeChip() {

    IconData icon;

    switch (_selectedContent.type) {

      case 'VIDEO':
        icon =
            Icons.play_circle_outline;
        break;

      case 'PDF':
        icon =
            Icons.picture_as_pdf_outlined;
        break;

      case 'TEST':
        icon = Icons.quiz_outlined;
        break;

      default:
        icon =
            Icons.insert_drive_file_outlined;
    }

    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),

      decoration: BoxDecoration(
        color:
            AppColors.primary
                .withOpacity(0.1),

        borderRadius:
            BorderRadius.circular(50),
      ),

      child: Row(
        mainAxisSize:
            MainAxisSize.min,

        children: [

          Icon(
            icon,
            size: 16,
            color:
                AppColors.primary,
          ),

          const SizedBox(width: 6),

          Text(
            _selectedContent.type,

            style:
                AppTextStyles.caption
                    .copyWith(
              color:
                  AppColors.primary,
              fontWeight:
                  FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }


}

class _LearningViewer
    extends StatelessWidget {

  const _LearningViewer({
    required this.isVideo,
    required this.isPdf,
    required this.isTest,
    required this.loadingPdf,
    required this.pdfUrl,
    required this.content,
  });

  final bool isVideo;

  final bool isPdf;

  final bool isTest;

  final bool loadingPdf;

  final String? pdfUrl;

  final ContentModel content;

  static const double
    _videoViewerRatio = 0.30;

static const double
    _pdfViewerRatio = 0.25;

  @override
  Widget build(BuildContext context) {

    /// VIDEO
    if (isVideo) {

      return Container(
       height:
    MediaQuery.of(context)
            .size
            .height *
        _videoViewerRatio,
        width: double.infinity,
        color: Colors.black,

        child: Center(
          child: Icon(
            Icons.play_circle_fill_rounded,
            size: 72,
            color:
                Colors.white
                    .withOpacity(0.9),
          ),
        ),
      );
    }

    /// PDF
    if (isPdf) {

      return SizedBox(
       height:
    MediaQuery.of(context)
            .size
            .height *
        _pdfViewerRatio,

        child:
            loadingPdf
                ? const Center(
                    child:
                        CircularProgressIndicator(),
                  )
                : pdfUrl == null
                    ? const Center(
                        child: Text(
                          'Unable to load PDF',
                        ),
                      )
                    : SfPdfViewer.network(
                        pdfUrl!,
                      ),
      );
    }

    /// TEST
    if (isTest) {

      return Container(
        height: 240,
        width: double.infinity,
        color: AppColors.secondary,

        child: Center(
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,

            children: [

              const Icon(
                Icons.quiz_rounded,
                color: Colors.white,
                size: 64,
              ),

              const SizedBox(height: 16),

              Text(
                'Test Series',

                style:
                    AppTextStyles.title
                        .copyWith(
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return const SizedBox();
  }
}
