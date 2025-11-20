import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class ExploreScreen extends StatefulWidget{
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreen();
}

class _ExploreScreen extends State<ExploreScreen>{
  @override
  Widget build(BuildContext context){
    return Scaffold(body: Center(
        child: Text('Explore Screen'),),
    );
  }
}