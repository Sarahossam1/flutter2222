import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:instagram_final/screens/explore.dart';
import 'package:instagram_final/screens/explores.dart';
import 'package:instagram_final/screens/home.dart';
import 'package:instagram_final/screens/post.dart';
import 'package:instagram_final/screens/profile.dart';
import 'package:instagram_final/screens/reels.dart';
import 'package:instagram_final/screens/upload.dart';

class Navigations_Screen extends StatefulWidget {
  const Navigations_Screen({super.key});

  @override
  State<Navigations_Screen> createState() => _Navigations_ScreenState();
}
int _currentIndex=0;
class _Navigations_ScreenState extends State<Navigations_Screen> {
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
  @override
  Widget build(BuildContext context){
    return Scaffold(
      bottomNavigationBar: Container(
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _currentIndex,
          onTap: navigationTapped,
          items: [
            const BottomNavigationBarItem(
              icon: Icon(Icons.home_filled, color: Colors.black),
              label: '',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.search, color: Colors.black),
              label: '',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.add_box_rounded, color: Colors.black),
              label: '',
            ),
            BottomNavigationBarItem(
              icon: Image.asset('assets/reel.png', height: 20),
              label: '',
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.person, color: Colors.black),
              label: '',
            ),
          ],
        ),
      ),

      body: PageView(
        controller:pageController ,
        onPageChanged: onPageChanged,
        children: const [
          HomeScreen(),
          Explore(),
          UploadScreen(),
          ReelsScreen(),
          ProfileScreen(),
        ],
      ),
    );
  }
}