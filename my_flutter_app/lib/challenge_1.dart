import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'my first app',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF0ffff8)),
      ),
      home: Scaffold(
        backgroundColor: Color(0xFF70A695),
        appBar: AppBar(
          title: Text('MyApp'),
          backgroundColor: Theme.of(context).colorScheme.primary,
          leading: Icon(Icons.arrow_back),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 30),
              child: Row(
                children: [
                  Icon(Icons.headphones),
                  SizedBox(width: 20),
                  Icon(Icons.perm_camera_mic_rounded),
                ],
              ),
            ),
          ],
        ),
        body: Center(
          child: Container(
            width: 347,
            height: 243,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black87,
                  offset: Offset(4, 4), // X, Y offset
                  blurRadius: 10,       // Softness of the shadow
                  spreadRadius: 1,      // How far the shadow spreads
                ),
              ],
            ),
            child: Column(
              children: [
                Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(60),
                      color: Colors.black87
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(60),
                    child: Image.asset('assets/images/img.jpeg',fit: BoxFit.fill,),
                  ),
                ),
                SizedBox(height: 16,),

                Text(
                  'Sophia Carter',
                  style: TextStyle(
                      color: Colors.black87,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      fontStyle: FontStyle.italic
                  ),
                ),
                Text(
                  'Product Designer',
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                    wordSpacing: 5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
