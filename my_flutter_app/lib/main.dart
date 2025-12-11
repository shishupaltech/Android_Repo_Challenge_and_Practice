import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Counter App',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const CounterApp(),
    );
  }
}

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int _counter = 0;
  Color _textColor = Colors.blue;

  void _increment() {
    setState(() {
      _counter++;

      // Generate random RGB color
      _textColor = Color.fromRGBO(
        Random().nextInt(256), // R
        Random().nextInt(256), // G
        Random().nextInt(256), // B
        1, // opacity
      );
    });
  }

  void _decrement() {
    setState(() {
      _counter--;

      // Generate random RGB color
      _textColor = Color.fromRGBO(
        Random().nextInt(256), // R
        Random().nextInt(256), // G
        Random().nextInt(256), // B
        1, // opacity
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        leading: Icon(Icons.arrow_back),
        title: const Text('Counter App'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Number is Increasing',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
              ),
            ),
            const SizedBox(height: 30),

            // AnimatedSwitcher for counter animation
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 400),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Text(
                '$_counter',
                // Key ensures AnimatedSwitcher knows this is a new widget
                key: ValueKey<int>(_counter),
                style: TextStyle(
                  fontSize: 100,
                  fontWeight: FontWeight.bold,
                  color: _textColor,
                ),
              ),
            ),
          ],
        ),
      ),

      floatingActionButton: Padding(
        padding: EdgeInsets.only(left: 50,right: 30),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 10,
          children:[

            FloatingActionButton(
              onPressed: _increment,
              backgroundColor: Colors.blueAccent,
              child: const Icon(Icons.add),
            ),
            FloatingActionButton(
              onPressed: _decrement,
              backgroundColor: Colors.red.shade300,
              child: const Icon(Icons.remove),
            ),

          ],
        ),
      ),

    );
  }
}
