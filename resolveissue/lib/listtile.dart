import 'package:flutter/material.dart';

void main(){
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wrap App',
      debugShowCheckedModeBanner: false,
      home: WrapPage(),
    );
  }
}
class WrapPage extends StatelessWidget {
  const WrapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Wrap in Flutter'),
      ),
      body:Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.orange,
              radius: 30,
              child: IconTheme(
                data: IconThemeData(color: Colors.grey, size: 40,),
                child: Icon(Icons.phone),
              ),
            ),

            title: Text('Shishupal Singh'),
            subtitle: Text('Tap to see profile'),
            trailing: Icon(Icons.arrow_forward_ios),
            tileColor: Colors.red,
            selected: true,
            selectedTileColor: Colors.green,
            selectedColor: Colors.orange,
            onTap: () {
              print('User tapped');
            },
          ),
          SizedBox(height: 20,),
          Text('Hello'),
        ],
      ),




    );
  }
}

