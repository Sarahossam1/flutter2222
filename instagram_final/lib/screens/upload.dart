import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_final/screens/uploadpost.dart';
import 'package:instagram_final/screens/uploadreel.dart';

class UploadScreen extends StatefulWidget{
  const UploadScreen ({super.key});

  @override
  State<UploadScreen> createState()=> _UploadScreenState();
}
int _currentIndex=0;
class _UploadScreenState extends State<UploadScreen>{
  late PageController  pageController;
  @override
  void initState(){
    super.initState();
    pageController = PageController();
  }
  @override
  void dispose(){
    super.dispose();
    pageController.dispose();
  }
  onPageChanged(int page){
    setState(() {
      _currentIndex=page;
    });
  }
  navigationTapped(int page){
    pageController.jumpToPage(page);
  }
  Widget build(BuildContext context){
    return Scaffold(
      body: SafeArea(child: Stack(
        alignment:Alignment.bottomCenter ,
        children: [PageView(
        controller: pageController,
        onPageChanged:onPageChanged ,
        children: const [UploadPostScreen(),UploadReelScreen(),
        ],
      ),
        AnimatedPositioned(
          duration: const Duration(microseconds: 300),
          bottom: 10.h,
          right: _currentIndex==0?100.w:150.w,
          child: GestureDetector(
            onTap: () {
              setState(() {
                _currentIndex = _currentIndex == 0 ? 1 : 0;
                pageController.animateToPage(
                  _currentIndex,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                );
              });
            },
            child: Container(
              width: 120.w,
              height: 30.h,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.6),
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    'post',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                      color: _currentIndex == 0 ? Colors.white : Colors.grey,
                    ),
                  ),
                  Text(
                    'Reels',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                      color: _currentIndex == 1 ? Colors.white : Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
      ),
      ),
    );
  }
}