import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:video_player/video_player.dart';
import 'package:instagram_final/data/firebase_servise/firestore.dart';
import 'package:instagram_final/data/firebase_servise/storage.dart';

class Reele extends StatefulWidget {
  final File videoFile;
  Reele(this.videoFile, {super.key});

  @override
  State<Reele> createState() => _ReeleState();
}

class _ReeleState extends State<Reele> {
  final caption = TextEditingController();
  late VideoPlayerController controller;

  bool _isInitialized = false;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _initializeController();
  }

  Future<void> _initializeController() async {
    controller = VideoPlayerController.file(widget.videoFile);
    try {
      await controller.initialize();
      if (mounted) {
        setState(() {
          _isInitialized = true;
        });
        controller.setLooping(true);
        controller.setVolume(1.0);
        controller.play();
      }
    } catch (e) {
      debugPrint('Error initializing video controller: $e');
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: false,
        title: Text('New Reels', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: isLoading
            ? const Center(
                child: CircularProgressIndicator(color: Colors.black),
              )
            : Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Column(
                  children: [
                    SizedBox(height: 30.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 40.w),
                      child: Container(
                        width: 270.w,
                        height: 420.h,
                        child: _isInitialized
                            ? AspectRatio(
                                aspectRatio: controller.value.aspectRatio,
                                child: VideoPlayer(controller),
                              )
                            : const CircularProgressIndicator(),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    SizedBox(
                      height: 60,
                      width: 280.w,
                      child: TextField(
                        controller: caption,
                        maxLines: 10,
                        decoration: const InputDecoration(
                          hintText: 'Write a caption',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                    Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        GestureDetector(
                          onTap: () async {
                            setState(() {
                              isLoading = true;
                            });

                            try {
                              String reelsUrl = await StorageProvider().uploadImage(widget.videoFile, folder: 'Reels');

                              await Firebase_Firestore().CreateReel(
                                video: reelsUrl,
                                caption: caption.text,
                              );

                              Navigator.of(context).pop();
                            } catch (e) {
                              debugPrint('Upload/Post failed: $e');
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Failed to post: $e')),
                              );
                            } finally {
                              setState(() {
                                isLoading = false;
                              });
                            }
                          },
                          child: Container(
                            alignment: Alignment.center,
                            height: 30.h,
                            width: 150.w,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: Colors.black,
                              ),
                              borderRadius: BorderRadius.circular(10.r),
                            ),
                            child: Text(
                              'Save draft',
                              style: TextStyle(fontSize: 16.sp),
                            ),
                          ),
                        ),
                        Container(
                          alignment: Alignment.center,
                          height: 45.h,
                          width: 150.w,
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(10.r),
                          ),
                          child: Text(
                            'share',
                            style: TextStyle(
                              fontSize: 16.sp,
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
      ),
    );
  }
}
