import 'dart:io';

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Day 2',
      home: Scaffold(
        appBar: AppBar(title: Text('Day 2')),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Center(
              child: Container(
                color: Colors.red,
                width: 400,
                height: 400,
                child: Container(
                  color: Colors.red,
                  width: 400,
                  height: 400,
                  child: Stack(

                    alignment: Alignment.center,
                    children: [
                      Image.asset('assets/images/img.jpeg',fit:BoxFit.cover,width: 400,height: 400,),
                      Positioned(top:50,left:50,child: Image.asset('assets/images/shishupalsingh.jpeg',width: 100,height: 100,alignment: Alignment(20, 10),)),
                      Positioned(
                        top: 60,
                        left: 10,
                        child: Text("Overlay Text",style: TextStyle(fontSize: 25),),
                      ),
                    ],
                  )
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
