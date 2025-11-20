import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:instagram_final/util/imagecached.dart';
import 'package:instagram_final/widgets/comments.dart';
import 'package:instagram_final/widgets/like.dart';
import 'package:intl/intl.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:instagram_final/data/firebase_servise/firestore.dart';

class PostW extends StatefulWidget {
  final dynamic snapshot;
  const PostW(this.snapshot, {super.key});

  @override
  State<PostW> createState() => _PostWState();
}

class _PostWState extends State<PostW> {
  bool isAnimating = false;
  late bool isLiked;
  late int likesCount;
  final String uid = FirebaseAuth.instance.currentUser!.uid;

  @override
  void initState() {
    super.initState();
    final likeList = widget.snapshot['like'] as List;
    isLiked = likeList.contains(uid);
    likesCount = likeList.length;
  }

  String _formatInstagramDate(DateTime postDate) {
    final now = DateTime.now();
    final difference = now.difference(postDate);

    if (difference.inMinutes < 1) {
      return difference.inSeconds < 5 ? "Just now" : "${difference.inSeconds} seconds ago";
    } else if (difference.inMinutes < 60) {
      return "${difference.inMinutes} minutes ago";
    } else if (difference.inHours < 24) {
      return "${difference.inHours} hours ago";
    } else if (difference.inDays < 7) {
      return "${difference.inDays} days ago";
    } else {
      return DateFormat('MMMM d').format(postDate);
    }
  }

  void triggerLikeAnimation() async {
    // Only like if not already liked
    if (!isLiked) {
      await Firebase_Firestore().toggleLikePost(widget.snapshot['postId'], widget.snapshot['like'], type: 'posts');

      setState(() {
        isLiked = true;
        likesCount++;
      });
    }

    setState(() => isAnimating = true);

    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) setState(() => isAnimating = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final snapshot = widget.snapshot;

    return Column(
      children: [
        Container(
          width: 415,
          height: 60,
          color: Colors.white,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 8),
            leading: ClipOval(
              child: SizedBox(
                width: 35,
                height: 35,
                child: CachedImage(snapshot['profile']),
              ),
            ),
            title: Text(snapshot['username'], style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.w600)),
            subtitle: Text(snapshot['location'], style: TextStyle(fontSize: 11.sp, color: Colors.black87)),
            trailing: const Icon(Icons.more_horiz, size: 20),
          ),
        ),
        GestureDetector(
          onDoubleTap: triggerLikeAnimation,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                width: 420,
                height: 400,
                child: CachedImage(snapshot['postImage']),
              ),
              LikeAnimation(
                isAnimating: isAnimating,
                duration: const Duration(milliseconds: 500),
                iconLike: true,
                child: Opacity(
                  opacity: isAnimating ? 1 : 0,
                  child: Icon(FontAwesomeIcons.solidHeart, color: Colors.red, size: 85),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 410,
          color: Colors.white,
          child: Column(
            children: [
              const SizedBox(height: 10),
              Row(
                children: [
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () async {
                      await Firebase_Firestore().toggleLikePost(
                        widget.snapshot['postId'],
                        widget.snapshot['like'],
                        type: 'posts',
                      );

                      setState(() {
                        isLiked = !isLiked;
                        isLiked ? likesCount++ : likesCount--;
                      });
                    },
                    child: Icon(
                      isLiked ? Icons.favorite : Icons.favorite_border,
                      size: 35,
                      color: isLiked ? Colors.red : Colors.black,
                    ),
                  ),
                  const SizedBox(width: 15),
                  GestureDetector(
                    onTap: () {
                      showBottomSheet(
                        backgroundColor: Colors.transparent,
                        context: context,
                        builder: (context) => Padding(
                          padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
                          child: DraggableScrollableSheet(
                            maxChildSize: 0.5,
                            initialChildSize: 0.5,
                            minChildSize: 0.2,
                            builder: (context, scrollController) =>
                                Comments('posts', snapshot['postId']),
                          ),
                        ),
                      );
                    },
                    child: Image.asset('assets/comment.png', height: 38),
                  ),
                  const SizedBox(width: 15),
                  Image.asset('assets/share.png', height: 32),
                  const Spacer(),
                  const Icon(FontAwesomeIcons.bookmark, color: Colors.black),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(right: 350.5, top: 2, bottom: 5),
                child: Text(
                  "$likesCount",
                  style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.w500),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Text('username ', style: TextStyle(fontSize: 17.sp, fontWeight: FontWeight.bold)),
                    const SizedBox(width: 5),
                    Text(snapshot['caption'], style: TextStyle(fontSize: 13.sp)),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15, top: 2),
                child: Row(
                  children: [
                    Text(
                      _formatInstagramDate(snapshot['time'].toDate()),
                      style: TextStyle(fontSize: 11.sp, color: Colors.grey[600]),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
