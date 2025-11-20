import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:instagram_final/util/imagecached.dart';
import 'package:video_player/video_player.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:instagram_final/data/firebase_servise/firestore.dart';
import 'comments.dart';
import 'like.dart';

class ReelsIt extends StatefulWidget {
  final dynamic snapshot;
  const ReelsIt(this.snapshot, {super.key});

  @override
  State<ReelsIt> createState() => _ReelsItState();
}

class _ReelsItState extends State<ReelsIt> {
  late VideoPlayerController controller;
  bool _isInitialized = false;
  bool play = true;
  bool isLiked = false;
  bool isAnimating = false;
  late int likeCount;
  final String uid = FirebaseAuth.instance.currentUser!.uid;

  @override
  void initState() {
    super.initState();
    _initializeController();
    isLiked = widget.snapshot['like'].contains(uid);
    likeCount = widget.snapshot['like'].length;
  }

  Future<void> _initializeController() async {
    controller = VideoPlayerController.network(widget.snapshot['reelsVideo']);
    try {
      await controller.initialize();
      if (mounted) {
        setState(() => _isInitialized = true);
        controller.setLooping(true);
        controller.setVolume(1.0);
        controller.play();
      }
    } catch (e) {
      debugPrint('Error initializing video controller: $e');
    }
  }

  // Double tap behavior: like if not already liked + animation
  void triggerLikeAnimation() async {
    if (!isLiked) {
      await Firebase_Firestore().toggleLikePost(
        widget.snapshot['postId'],
        widget.snapshot['like'],
        type: 'reels',
      );

      setState(() {
        isLiked = true;
        likeCount++;
      });
    }

    setState(() => isAnimating = true);

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) setState(() => isAnimating = false);
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.bottomRight,
      children: [
        GestureDetector(
          onTap: () {
            setState(() => play = !play);
            play ? controller.play() : controller.pause();
          },
          onDoubleTap: triggerLikeAnimation,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: double.infinity,
                height: 812.h,
                child: _isInitialized
                    ? AspectRatio(
                  aspectRatio: controller.value.aspectRatio,
                  child: VideoPlayer(controller),
                )
                    : const Center(child: CircularProgressIndicator()),
              ),
              LikeAnimation(
                isAnimating: isAnimating,
                duration: const Duration(milliseconds: 500),
                iconLike: true,
                child: Opacity(
                  opacity: isAnimating ? 1 : 0,
                  child: Icon(FontAwesomeIcons.solidHeart,
                      color: Colors.red, size: 85),
                ),
              ),
            ],
          ),
        ),
        if (!play)
          Center(
            child: CircleAvatar(
              backgroundColor: Colors.grey,
              radius: 35.r,
              child: Icon(Icons.play_arrow, size: 35.w, color: Colors.white),
            ),
          ),
        Positioned(
          top: 470.h,
          right: 15.w,
          child: Column(
            children: [
              GestureDetector(
                onTap: () async {
                  await Firebase_Firestore().toggleLikePost(
                    widget.snapshot['postId'],
                    widget.snapshot['like'],
                    type: 'reels',
                  );

                  setState(() {
                    isLiked = !isLiked;
                    isLiked ? likeCount++ : likeCount--;
                  });
                },
                child: Icon(
                  isLiked
                      ? FontAwesomeIcons.solidHeart
                      : FontAwesomeIcons.heart,
                  color: isLiked ? Colors.red : Colors.white,
                ),
              ),
              SizedBox(height: 3.h),
              Text(
                '$likeCount',
                style: TextStyle(fontSize: 12.sp, color: Colors.white),
              ),
              SizedBox(height: 15.h),
              GestureDetector(
                onTap: () {
                  showBottomSheet(
                    backgroundColor: Colors.transparent,
                    context: context,
                    builder: (context) {
                      return Padding(
                        padding: EdgeInsets.only(
                            bottom: MediaQuery.of(context).viewInsets.bottom),
                        child: DraggableScrollableSheet(
                          maxChildSize: 0.5,
                          initialChildSize: 0.5,
                          minChildSize: 0.2,
                          builder: (context, scrollController) {
                            return Comments(
                                'reels', widget.snapshot['postId']);
                          },
                        ),
                      );
                    },
                  );
                },
                child: Icon(FontAwesomeIcons.comment, color: Colors.white),
              ),
              SizedBox(height: 15.h),
              Icon(FontAwesomeIcons.paperPlane, color: Colors.white),
              SizedBox(height: 15.h),
              Icon(FontAwesomeIcons.bookmark, color: Colors.white),
            ],
          ),
        ),
        Positioned(
          bottom: 40.h,
          left: 10.w,
          right: 0,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  ClipOval(
                    child: SizedBox(
                      height: 35.h,
                      width: 35.w,
                      child: CachedImage(widget.snapshot['profile']),
                    ),
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    widget.snapshot['username'],
                    style: TextStyle(
                        fontSize: 13.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                  SizedBox(width: 10.w),
                  Container(
                    alignment: Alignment.center,
                    width: 60.w,
                    height: 25.h,
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(5.r),
                    ),
                    child: Text(
                      'Follow',
                      style: TextStyle(fontSize: 13.sp, color: Colors.white),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8.h),
              Text(
                widget.snapshot['caption'],
                style: TextStyle(fontSize: 13.sp, color: Colors.white),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
