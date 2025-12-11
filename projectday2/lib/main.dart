import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // ✅ Application Root
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // 🏷️ App Title (used in task switcher / browser)
      title: 'Complete MaterialApp Demo',

      // 🚫 Hides Debug Banner
      debugShowCheckedModeBanner: false,

      // 🎨 App-wide Light Theme
      theme: ThemeData(
        primarySwatch: Colors.teal,
        fontFamily: 'Roboto', // default font for the app
        textTheme: TextTheme(
          bodyLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),

      // 🌒 Optional Dark Theme
      darkTheme: ThemeData.dark(),

      // 🌓 Choose Light/Dark/System Theme
      themeMode: ThemeMode.system, // Try changing to ThemeMode.dark or .light

      // 🧭 Named Routes
      routes: {
        '/': (context) => HomeScreen(),
        '/profile': (context) => ProfileScreen(),
      },

      // Optionally: You can use `initialRoute` instead of `home`
      // initialRoute: '/',
    );
  }
}
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr, // 👈 Change to rtl for Right-to-Left
      child: Scaffold(
        appBar: AppBar(
          title: Text('Home Screen'),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Welcome to My App!',
                style: Theme.of(context).textTheme.bodyLarge, // 👈 Custom Text Style
              ),
              SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, '/profile'); // 👈 Route Navigation
                },
                child: Text('Go to Profile Page'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile")),
      body: Center(
        child: Text("You're on the Profile Page"),
      ),
    );
  }
}
