import 'package:flutter/material.dart';
import 'package:resolveissue/home_page.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BK Style Drawer + BottomNav',
      theme: ThemeData(fontFamily: 'Roboto', primarySwatch: Colors.brown),
      debugShowCheckedModeBanner: false,
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;

  final List<Widget> _bottomPages = [
    HomePage(),
    Center(child: Text("📦 Orders Page", style: TextStyle(fontSize: 24))),
    Center(child: Text("👤 Profile Page", style: TextStyle(fontSize: 24))),
  ];

  void _navigateToDrawerPage(BuildContext context, Widget page) {
    Navigator.pop(context); // Close drawer
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Burger King Style UI")),
      drawer: _buildCustomDrawer(context),
      body: _bottomPages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        selectedItemColor: Colors.brown,
        onTap: (index) => setState(() => _currentIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: "Orders"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  Widget _buildCustomDrawer(BuildContext context) {
    return Drawer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Colors.brown[50],
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.arrow_back),
                      Icon(Icons.notifications),
                    ],
                  ),
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.orange,
                      child: Icon(Icons.emoji_emotions, size: 32, color: Colors.white),
                    ),
                    SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Shishupal Sing...", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Text("7505234621", style: TextStyle(fontSize: 14)),
                        ],
                      ),
                    ),
                    Icon(Icons.edit, size: 20),
                  ],
                ),
                SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        icon: Icon(Icons.star, color: Colors.orange),
                        label: Text("Show Crowns", style: TextStyle(color: Colors.orange, fontSize: 12)),
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: Colors.orange),
                        ),
                        onPressed: () {},
                      ),
                    ),
                    SizedBox(width: 5),
                    Expanded(
                      child: ElevatedButton(
                        child: Text("Redeem"),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                _drawerItem(context, Icons.access_time, "Recent Orders", RecentOrdersPage()),
                _drawerItem(context, Icons.location_on, "Saved Addresses", SavedAddressesPage()),
                _drawerItem(context, Icons.local_offer, "Saved King Deals", KingDealsPage()),
                _drawerItem(context, Icons.account_balance, "BK Wall", BkWallPage()),
                Divider(),
                _drawerItem(context, Icons.help, "FAQs & Support", FaqPage()),
                _drawerItem(context, Icons.description, "Legal Terms", LegalTermsPage()),
                _drawerItem(context, Icons.local_fire_department, "Nutrition Info", NutritionPage()),
                _drawerItem(context, Icons.file_copy, "FSSAI", FssaiPage()),
              ],
            ),
          ),
          Divider(),
          ListTile(
            leading: Icon(Icons.logout, color: Colors.red),
            title: Text("Logout", style: TextStyle(color: Colors.red)),
            onTap: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Logout clicked")));
            },
          ),
        ],
      ),
    );
  }

  Widget _drawerItem(BuildContext context, IconData icon, String title, Widget page) {
    return ListTile(
      leading: Icon(icon, color: Colors.brown),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
      onTap: () => _navigateToDrawerPage(context, page),
    );
  }
}
class RecentOrdersPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Recent Orders")),
    body: Center(child: Text("📦 Recent Orders Page", style: TextStyle(fontSize: 24))),
  );
}

class SavedAddressesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Saved Addresses")),
    body: Center(child: Text("📍 Saved Addresses Page", style: TextStyle(fontSize: 24))),
  );
}

class KingDealsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Saved King Deals")),
    body: Center(child: Text("🎁 Saved Deals Page", style: TextStyle(fontSize: 24))),
  );
}

class BkWallPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("BK Wall")),
    body: Center(child: Text("🏰 BK Wall Page", style: TextStyle(fontSize: 24))),
  );
}

class FaqPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("FAQs & Support")),
    body: Center(child: Text("❓ FAQ Page", style: TextStyle(fontSize: 24))),
  );
}

class LegalTermsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Legal Terms")),
    body: Center(child: Text("📜 Legal Terms Page", style: TextStyle(fontSize: 24))),
  );
}

class NutritionPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("Nutrition Info")),
    body: Center(child: Text("🔥 Nutrition Info Page", style: TextStyle(fontSize: 24))),
  );
}

class FssaiPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text("FSSAI")),
    body: Center(child: Text("📄 FSSAI Page", style: TextStyle(fontSize: 24))),
  );
}
