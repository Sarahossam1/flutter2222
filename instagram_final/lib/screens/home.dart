import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:instagram_final/widgets/postw.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  FirebaseAuth _auth=FirebaseAuth.instance;
  FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            SizedBox(
              width: 130,
              height: 50,
              child: Image.asset('assets/Instagram_logo.png'),
            ),
            const Spacer(),
              Row(
              mainAxisSize: MainAxisSize.min,
              children:
              [
                const Icon(Icons.favorite_border,size: 30, color: Colors.black),
                SizedBox(width: 10),
                Image.asset('assets/dm.png',height: 25,),
              ],
            ),
          ],
        ),
      ),
      body: CustomScrollView(
        slivers: [
          StreamBuilder(stream: _firebaseFirestore.collection('posts').orderBy('time',descending: true).snapshots(),
            builder:(context,snapshot){
            return SliverList(
            delegate: SliverChildBuilderDelegate(
                  (context,index) {
                    if(!snapshot.hasData) {
                      return Center(child: CircularProgressIndicator());
                    }
                    
                return PostW(snapshot.data!.docs[index].data());
              },
              childCount: snapshot.data==null?0:snapshot.data!.docs.length, // You can change this to however many items you want to show
            ),
          );
          },
          )
        ],
      ),
    );
  }
}