import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_final/screens/uploadcaption.dart';
import 'package:photo_manager/photo_manager.dart';// Add this import

class UploadPostScreen extends StatefulWidget {
  const UploadPostScreen({super.key});

  @override
  State<UploadPostScreen> createState() => _UploadPostScreenState();
}

class _UploadPostScreenState extends State<UploadPostScreen> {
  final List<Widget> _medList = [];
  final List<File> path = [];
  File? _file;
  int currentPage = 0;
  int? lastPage;
  @override
  _fetchNewMedia() async {
    lastPage = currentPage;
    final PermissionState ps = await PhotoManager.requestPermissionExtend();
    if (ps.isAuth) {
      List<AssetPathEntity> album = await PhotoManager.getAssetPathList(onlyAll: true);
      List<AssetEntity> media = await album[0].getAssetListPaged(page: currentPage, size: 60);


      for(var asset in media){
        if(asset.type==AssetType.image){
          final file = await asset.file;
          if(file !=null){
            path.add(File(file.path));
            if(path.length == 1) { // Set initial file only for the first image
              _file = path[0];
            }
          }
        }
      }
      List<Widget> temp = [];
      for (var asset in media) {
        temp.add(FutureBuilder(
          future: asset.thumbnailDataWithSize(ThumbnailSize(400, 400)),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done){
              return Image.memory(
                snapshot.data!,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              );
            }
            return Container();
          },
        ));
      }
      setState(() {
        _medList.addAll(temp);
        currentPage++;
      });
    }
  }


@override
void initState(){
    super.initState();
    _fetchNewMedia();
}
int indexx=0;
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'New Post',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: false,
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 10.w),
            child: Center(
              child: GestureDetector(
               onTap: () {
                 Navigator.of(context).push(MaterialPageRoute(builder: (context)=>Uploadcaption(_file!),));
              },
                child: Text(
                  'Next',
                  style: TextStyle(fontSize: 15.sp, color: Colors.blue),
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                height: 375,
                width: double.infinity,
                child: _medList.isNotEmpty ? _medList[indexx] : Container(),
              ),
              Container(
                width: double.infinity,
                height: 40.h,
                color: Colors.white,
                child: Row(
                  children: [
                    SizedBox(width: 10.w),
                    Text('Recent', style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600)),
                  ],
                ),
              ),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: _medList.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 2,
                  crossAxisSpacing: 2,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        indexx = index;
                        _file = path[index]; // Update the selected file when tapping an image
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        border: indexx == index ? Border.all(color: Colors.blue, width: 2) : null,
                      ),
                      child: _medList[index],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}