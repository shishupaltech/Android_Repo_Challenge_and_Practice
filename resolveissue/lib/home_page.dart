import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Text('Welcome to Our App',style: TextStyle(fontSize: 26),),
            Text('Explore the features and information we offer. '
                'Stay updated with the latest news and insights.',textAlign: TextAlign.center,)
          ],
        ),
        Padding(
            padding: EdgeInsets.symmetric(horizontal: 16,vertical: 30),
            child: Text(
              'App Hightlist',
              style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold),
            )
        ),
        ListTile(
          leading:Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Color(0xFFe9edf5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.explore),
          ),
          title: Text('Explore'),
          subtitle: Text('Discover new content and features'),
        ),
        ListTile(
          leading:Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Color(0xFFe9edf5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.email),
          ),
          title: Text('Contact'),
          subtitle: Text('Get in touch with us for assistance'),
        )
      ],
    );
  }
}
