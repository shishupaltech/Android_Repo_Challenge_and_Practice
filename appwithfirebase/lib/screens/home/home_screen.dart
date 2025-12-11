import 'package:appwithfirebase/screens/home/profile_screen.dart';
import 'package:flutter/material.dart';
import 'feed_screen.dart';
import 'create_post_screen.dart';
import '../../services/auth_service.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final uid = AuthServices.currentUser?.uid;

    return Scaffold(
      appBar: AppBar(
        title: const Text("SocialBuzz"),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => ProfileScreen(uid: uid!),
                ),
              );
            },
          )
        ],
      ),
      body: FeedScreen(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (_) => CreatePostScreen()));
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
