import 'package:flutter/material.dart';
import 'package:instagram_final/widgets/postw.dart';

class Postp extends StatelessWidget {
  final snapshot;
   Postp(this.snapshot,{super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: PostW(snapshot)),
    );
  }
}
