import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_final/screens/reele.dart';
import 'package:photo_manager/photo_manager.dart';

class UploadReelScreen extends StatefulWidget{
  const UploadReelScreen ({super.key});

  @override
  State<UploadReelScreen> createState()=> _UploadReelScreenState();
}

class _UploadReelScreenState extends State<UploadReelScreen>{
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
      if (album.isEmpty) {
        return;
      }
      List<AssetEntity> media = await album[0].getAssetListPaged(page: currentPage, size: 60);


      for(var asset in media){
        if(asset.type==AssetType.video){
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
              return Stack(
                children: [
                  Image.memory(
                    snapshot.data!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                  ),
                  if (asset.type == AssetType.video)
                    Positioned(
                      bottom: 5.h,
                      right: 5.w,
                      child: Container(
                        width: 35.w,
                        height: 15.h,
                        child: Row(
                          children: [
                            Text(
                              asset.videoDuration.inMinutes.toString(),
                              style:  TextStyle(
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              ':',
                              style:  TextStyle(
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              asset.videoDuration.inSeconds.toString(),
                              style:  TextStyle(
                                fontWeight: FontWeight.w500,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                ],
              );
            }
            return Container();
          },
        ),
        );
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
      appBar: AppBar(centerTitle:false,
      title:Text('New Reels',style: TextStyle(color: Colors.black),
      ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
    child: GridView.builder(
    shrinkWrap: true,itemCount: _medList.length,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: 3,
    mainAxisExtent: 250,
    crossAxisSpacing: 3.w,
    mainAxisSpacing: 5.h
    ),
    itemBuilder: (context,index) {
      return GestureDetector(onTap: () {
        setState(() {
        indexx = index;
        _file = path[index];
        Navigator.of(context).push(
            MaterialPageRoute(builder:
                (context) => Reele(_file!),
            ));
      });
    },
        child: _medList[index]);
    },
    ),
      ),
    );
  }
}