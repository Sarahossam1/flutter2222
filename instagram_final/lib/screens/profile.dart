import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_final/data/firebase_servise/firestore.dart';
import 'package:instagram_final/data/model/usermodel.dart';
import 'package:instagram_final/screens/postp.dart';
import 'package:instagram_final/util/imagecached.dart';
import 'package:instagram_final/widgets/postw.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreen();
}

class _ProfileScreen extends State<ProfileScreen> {
  final FirebaseFirestore _firebaseFirestore =FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: FutureBuilder(future:Firebase_Firestore().getUser(),
                  builder: (context,snapshot) {
                  if(!snapshot.hasData){
                    return SliverToBoxAdapter(child: const Center(child: CircularProgressIndicator()));
                  }
                  return Head(snapshot.data!);
                  },
                ),
              ),
              StreamBuilder(stream: _firebaseFirestore.collection('posts').where(
                  'uid',isEqualTo: _auth.currentUser!.uid).snapshots(),
                builder:(context,snapshot) {
                if (!snapshot.hasData) {
                  return SliverToBoxAdapter(
                    child: const Center(child: CircularProgressIndicator()));
                }
                var snapLength = snapshot.data!.docs.length;
                return SliverGrid(
                    delegate: SliverChildBuilderDelegate((context,index){
                      var snap = snapshot.data!.docs[index];
                      return GestureDetector(
                        onTap: (){
                          Navigator.of(context).push(MaterialPageRoute(builder: (context) => Postp(snap.data())));
                       },
                        child:
                        CachedImage(snap['postImage'],
                        ),
                      );
                      },
                        childCount: snapLength
                    ),
                    gridDelegate:const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,crossAxisSpacing: 1,mainAxisSpacing: 2,
                    ),
                );
                },
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget Head(Usermodel user) {
    return Container(
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 25.w, top: 10.h),
                      child: Text(
                        user.username,
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 10.h),
                          child: ClipOval(
                            child: SizedBox(
                              width: 80.w,
                              height: 80.h,
                              child: CachedImage(user.profile),
                            ),
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: EdgeInsets.only(left: 15.w, bottom: 10.h),
                              child: Text(
                                user.name,
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Row(
                              children: [
                                SizedBox(width: 25.w),
                                Text(
                                  '0',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16.sp,
                                  ),
                                ),
                                SizedBox(width: 60.w),
                                Text(
                                  user.followers.length.toString(),
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16.sp,
                                  ),
                                ),
                                SizedBox(width: 75.w),
                                Text(
                                  user.following.length.toString(),
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16.sp,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                SizedBox(width: 15.w),
                                Text(
                                  'posts',
                                  style: TextStyle(fontSize: 13.sp),
                                ),
                                SizedBox(width: 30.w),
                                Text(
                                  'followers',
                                  style: TextStyle(fontSize: 13.sp),
                                ),
                                SizedBox(width: 25.w),
                                Text(
                                  'following',
                                  style: TextStyle(fontSize: 13.sp),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 17.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 5.h),
                          Text(
                            'bio',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w300,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      child: Container(
                        alignment: Alignment.center,
                        height: 30.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(5.r),
                          border: Border.all(color: Colors.grey),
                        ),
                        child: Text('Edit profile'),
                      ),
                    ),
                    SizedBox(height: 5.h),
                    SizedBox(
                      width: double.infinity,
                      height: 35.h,
                      child: TabBar(
                        indicatorColor: Colors.black,
                        tabs: [
                          const Icon(Icons.grid_on, color: Colors.black),
                          Tab(icon: Image.asset('assets/reel.png', height: 20)),
                          const Icon(Icons.person_pin_outlined, color: Colors.black),
                        ],
                      ),
                    ),
                    SizedBox(height: 2,)
                  ],
                ),
              );
  }
}