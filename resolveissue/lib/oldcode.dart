import 'package:flutter/material.dart';

void main() {
  runApp(SocialPostUI());
}

class SocialPostUI extends StatelessWidget {
  const SocialPostUI({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header row with back button and menu
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Icon(Icons.arrow_back),
                    Icon(Icons.more_vert),
                  ],
                ),

                SizedBox(height: 16),

                // Profile Row
                Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundImage: AssetImage('assets/images/shishupalsingh.jpeg'), // avatar
                    ),
                    SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Jessica Williams",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                          "@jessicaw",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 16),

                // Post Text
                const Text(
                  "Just finished a fantastic hike in the mountains! The views were breathtaking, and the fresh air was so invigorating. "
                      "Feeling grateful for moments like these. #hiking #nature #mountains",
                  style: TextStyle(fontSize: 16),
                ),

                SizedBox(height: 16),

                // Image
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    'assets/images/shishupalsingh.jpeg',
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: 200,
                  ),
                ),

                SizedBox(height: 16),

                // Likes / Comments / Share
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: const [
                    IconWithText(icon: Icons.favorite_border, text: "23"),
                    IconWithText(icon: Icons.comment_outlined, text: "5"),
                    IconWithText(icon: Icons.send, text: "2"),
                  ],
                ),

                SizedBox(height: 8),
                const Text("23 likes", style: TextStyle(color: Colors.grey)),

                SizedBox(height: 16),

                // Comments
                const Text(
                  "Liam Carter: Looks amazing! I need to plan a trip soon.",
                  style: TextStyle(fontSize: 14),
                ),
                SizedBox(height: 4),
                const Text(
                  "Jessica Williams: You should, Liam! It’s definitely worth it.",
                  style: TextStyle(fontSize: 14),
                ),

                SizedBox(height: 16),

                // Comment Input
                Row(
                  children: [
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: AssetImage('assets/liam.png'), // user profile
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        height: 40,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Add a comment...",
                            style: TextStyle(color: Colors.grey),
                          ),
                        ),
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Reusable Icon + Text Row Widget
class IconWithText extends StatelessWidget {
  final IconData icon;
  final String text;

  const IconWithText({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20),
        SizedBox(width: 4),
        Text(text),
      ],
    );
  }
}
