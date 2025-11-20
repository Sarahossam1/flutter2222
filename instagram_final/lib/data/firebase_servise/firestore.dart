import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:instagram_final/data/model/usermodel.dart';
import 'package:instagram_final/util/exeption.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

class Firebase_Firestore {
  final FirebaseFirestore _firebaseFirestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  Future<bool> CreateUser({
    required String email,
    required String username,
    required String profile,
    required String name,
  }) async {
    await _firebaseFirestore.collection('users').doc(_auth.currentUser!.uid).set({
      'email': email,
      'username': username,
      'name': name,
      'profile': profile,
      'followers': [],
      'following': [],
    });
    return true;
  }

  Future<Usermodel> getUser() async {
    try {
      final userDoc = await _firebaseFirestore
          .collection('users')
          .doc(_auth.currentUser!.uid)
          .get();

      final data = userDoc.data()!;
      return Usermodel(
        data['email'],
        data['username'],
        data['name'],
        data['profile'],
        data['followers'],
        data['following'],
      );
    } on FirebaseException catch (e) {
      throw exceptions(e.message.toString());
    }
  }

  Future<bool> CreatePost({
    required String postImage,
    required String caption,
    required String location,
  }) async {
    var uid = Uuid().v4();
    DateTime date = DateTime.now();
    Usermodel user = await getUser();

    await _firebaseFirestore.collection('posts').doc(uid).set({
      'postImage': postImage,
      'username': user.username,
      'profile': user.profile,
      'name': user.name,
      'caption': caption,
      'location': location,
      'uid': _auth.currentUser!.uid,
      'postId': uid,
      'like': [],
      'time': date,
    });

    return true;
  }

  Future<bool> CreateReel({
    required String video,
    required String caption,
  }) async {
    var uid = Uuid().v4();
    DateTime date = DateTime.now();
    Usermodel user = await getUser();

    await _firebaseFirestore.collection('reels').doc(uid).set({
      'reelsVideo': video,
      'username': user.username,
      'profile': user.profile,
      'name': user.name,
      'caption': caption,
      'uid': _auth.currentUser!.uid,
      'postId': uid,
      'like': [],
      'time': date,
    });

    return true;
  }

  Future<bool> Comments({
    required String comment,
    required String type,
    required String uidd,
  }) async {
    var uid = Uuid().v4();
    DateTime date = DateTime.now();
    Usermodel user = await getUser();

    await _firebaseFirestore
        .collection(type)
        .doc(uidd)
        .collection('comments')
        .doc(uid)
        .set({
      'username': user.username,
      'profile': user.profile,
      'comment': comment,
      'CommentUid': uid,
      'like': [],
      'time': date,
    });

    return true;
  }

  Future<void> toggleLikePost(String postId, List likeList, {String type = 'posts'}) async {
    String uid = _auth.currentUser!.uid;
    final docRef = _firebaseFirestore.collection(type).doc(postId);

    try {
      if (likeList.contains(uid)) {
        await docRef.update({
          'like': FieldValue.arrayRemove([uid])
        });
      } else {
        await docRef.update({
          'like': FieldValue.arrayUnion([uid])
        });
      }
    } catch (e) {
      debugPrint('Error toggling like: $e');
    }
  }
}
