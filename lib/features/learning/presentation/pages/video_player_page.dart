import 'package:chewie/chewie.dart';

import 'package:flutter/material.dart';

import 'package:video_player/video_player.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';

class VideoPlayerPage
    extends StatefulWidget {

  const VideoPlayerPage({
    required this.title,
    required this.videoUrl,
    super.key,
  });

  final String title;

  final String videoUrl;

  @override
  State<VideoPlayerPage>
      createState() =>
          _VideoPlayerPageState();
}

class _VideoPlayerPageState
    extends State<VideoPlayerPage> {

  VideoPlayerController?
      _videoController;

  ChewieController?
      _chewieController;

  bool _loading = true;

  bool _hasError = false;

  @override
  void initState() {
    super.initState();

    _initialize();
  }

  Future<void> _initialize() async {

    try {

      _videoController =
          VideoPlayerController
              .networkUrl(
        Uri.parse(
          widget.videoUrl,
        ),
      );

      await _videoController!
          .initialize();

      _chewieController =
          ChewieController(
        videoPlayerController:
            _videoController!,

        autoPlay: true,

        looping: false,

        allowFullScreen: true,

        allowMuting: true,

        allowPlaybackSpeedChanging:
            true,

        showControlsOnInitialize:
            false,

        materialProgressColors:
            ChewieProgressColors(
          playedColor:
              AppColors.primary,

          handleColor:
              AppColors.primary,

          bufferedColor:
              Colors.white24,

          backgroundColor:
              Colors.white12,
        ),
      );

      setState(() {

        _loading = false;
      });

    } catch (e) {

      setState(() {

        _loading = false;

        _hasError = true;
      });
    }
  }

  @override
  void dispose() {

    _chewieController
        ?.dispose();

    _videoController
        ?.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          Colors.black,

      appBar: AppBar(
        elevation: 0,

        backgroundColor:
            Colors.black,

        foregroundColor:
            Colors.white,

        centerTitle: false,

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
                      .title
                      .copyWith(
                color:
                    Colors.white,
              ),
            ),

            if (_videoController !=
                    null &&
                _videoController!
                    .value
                    .isInitialized)
              Text(
                '${_formatDuration(
                  _videoController!
                      .value
                      .duration,
                )} video',

                style:
                    AppTextStyles
                        .caption
                        .copyWith(
                  color:
                      Colors.white70,
                ),
              ),
          ],
        ),
      ),

      body:
          _loading
              ? _loadingView()
              : _hasError
              ? _errorView()
              : _playerView(),
    );
  }

  Widget _loadingView() {

    return Center(
      child: Column(
        mainAxisSize:
            MainAxisSize.min,

        children: [

          const CircularProgressIndicator(
            color:
                AppColors.primary,
          ),

          const SizedBox(
            height: 18,
          ),

          Text(
            'Preparing video...',

            style:
                AppTextStyles
                    .bodyMedium
                    .copyWith(
              color:
                  Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  Widget _errorView() {

    return Center(
      child: Padding(
        padding:
            const EdgeInsets.all(
          AppSpacing.xl,
        ),

        child: Column(
          mainAxisSize:
              MainAxisSize.min,

          children: [

            const Icon(
              Icons.error_outline,
              color:
                  Colors.white70,
              size: 70,
            ),

            const SizedBox(
              height: 20,
            ),

            Text(
              'Unable to load video',

              style:
                  AppTextStyles
                      .heading2
                      .copyWith(
                color:
                    Colors.white,
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            Text(
              'Please try again later.',

              textAlign:
                  TextAlign.center,

              style:
                  AppTextStyles
                      .bodyMedium
                      .copyWith(
                color:
                    Colors.white70,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _playerView() {

    return Center(
      child: AspectRatio(
        aspectRatio:
            _videoController!
                .value
                .aspectRatio,

        child: ClipRRect(
          borderRadius:
              BorderRadius.circular(
            0,
          ),

          child: Chewie(
            controller:
                _chewieController!,
          ),
        ),
      ),
    );
  }

  String _formatDuration(
    Duration duration,
  ) {

    final minutes =
        duration.inMinutes;

    final seconds =
        duration.inSeconds %
            60;

    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }
}