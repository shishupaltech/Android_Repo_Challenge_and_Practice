import 'package:flutter/material.dart';
void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});
  @override
  Widget build(BuildContext context){
    return MaterialApp(
      title: 'Challenge 1',
      theme: ThemeData(
        primarySwatch: Colors.grey,
      ),
      home:Scaffold(
        appBar: AppBar(
          backgroundColor: Theme.of(context).primaryColorDark,
          title: Text('Hello'),
        ),
        body: Center(
          child: Container(
            width: 400,
            height: 300,
            decoration: BoxDecoration(
                gradient: LinearGradient(
                colors: [
                Color(0xFFF2C8A0),
                Color(0xFFAEDFF7),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.5),
                    spreadRadius: 5,
                    blurRadius: 7,
                    offset: Offset(0, 10),
                  )
                ],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Center(

                  child: Container(

                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: Color(0xFFF2C8A0),
                    ),

                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text('Sophia Carter',style: TextStyle(fontSize: 25,fontWeight: FontWeight.bold),),
                ),
                Text('Product Design',style: TextStyle(fontSize: 18),),
              ],
            ),
          ),
        ),
      ),
    );
  }
}