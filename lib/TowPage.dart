import 'package:flutter/material.dart';
class TowPage extends StatelessWidget {
  final String name ;
  TowPage({super.key,required this .name});


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('tow page '),

      ),
      body: Center(child: Text(name),),

    );
  }
}