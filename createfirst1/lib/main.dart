import 'package:flutter/material.dart';
void main(){
  runApp(MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyFirst App',
      home: Scaffold(
        appBar: AppBar(
          title: Text('MyFirst App'),
        ),
        body:Column(

          children: [
            Container(
                width: 50,
                height: 50,
                color: Colors.purple,
              ),
            SizedBox(height: 20,),
            Container(
              width: 50,
              height: 50,
              color: Colors.green,
            ),
            Container(
              width: 50,
              height: 50,
              color: Colors.red,
            ),

          ],
        )
      ),
    );
  }
}
