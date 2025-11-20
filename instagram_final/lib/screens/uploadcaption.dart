import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_final/data/firebase_servise/firestore.dart';
import 'package:instagram_final/data/firebase_servise/storage.dart';

class Uploadcaption extends StatefulWidget {
  final File _file;
  Uploadcaption(this._file, {super.key});

  @override
  State<Uploadcaption> createState() => _UploadcaptionState();
}

class _UploadcaptionState extends State<Uploadcaption> {
  final caption = TextEditingController();
  final location = TextEditingController();
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        iconTheme: const IconThemeData(color: Colors.black),
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text('New post', style: TextStyle(color: Colors.black)),
        centerTitle: false,
        actions: [
          Center(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.w),
              child: GestureDetector(
                onTap: () async {
                  setState(() {
                    isLoading = true;
                  });

                  try {
                    // Upload to Supabase under 'posts' folder
                    String postUrl = await StorageProvider().uploadImage(widget._file, folder: 'posts');

                    // Then create the post in Firebase
                    await Firebase_Firestore().CreatePost(
                      postImage: postUrl,
                      caption: caption.text,
                      location: location.text,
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

                child: Text(
                  'Share',
                  style: TextStyle(color: Colors.blue, fontSize: 15.sp),
                ),
              ),
            ),
          )
        ],
      ),
      body: SafeArea(
        child: isLoading
            ?  Center(child: CircularProgressIndicator(color: Colors.black))
            : Padding(
          padding: EdgeInsets.only(top: 10.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                child: Row(
                  children: [
                    Container(
                      width: 65.w,
                      height: 65.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        image: DecorationImage(
                          image: FileImage(widget._file),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    SizedBox(
                      width: 280.w,
                      height: 60.h,
                      child: TextField(
                        controller: caption,
                        decoration: const InputDecoration(
                          hintText: 'Caption',
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const Divider(),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: SizedBox(
                  width: 280.w,
                  height: 30.h,
                  child: TextField(
                    controller: location,
                    decoration: const InputDecoration(
                      hintText: 'Location',
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
