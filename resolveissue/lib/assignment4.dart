import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Interactive Demo',
      theme: ThemeData.dark(useMaterial3: true),
      home: const InteractiveDemo(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class InteractiveDemo extends StatefulWidget {
  const InteractiveDemo({super.key});

  @override
  State<InteractiveDemo> createState() => _InteractiveDemoState();
}

class _InteractiveDemoState extends State<InteractiveDemo> {
  final ValueNotifier<int> _counter = ValueNotifier<int>(0);
  bool _showWidget = false;
  final List<bool> _taskCompleted = [false, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Interactive Demo"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            // Counter
            const Text("Counter", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Text("Tap the button to increment the counter.\n"),
            ValueListenableBuilder(
              valueListenable: _counter,
              builder: (context, value, _) => Text("Count: $value", style: const TextStyle(fontSize: 16)),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => _counter.value++,
              child: const Text("Increment"),
            ),

            const Divider(height: 40),

            // Toggle Visibility
            const Text("Toggle Visibility", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Text("Toggle the visibility of the widget below.\n"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Show Widget"),
                Switch(
                  value: _showWidget,
                  onChanged: (val) => setState(() => _showWidget = val),
                ),
              ],
            ),
            if (_showWidget)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  'https://images.unsplash.com/photo-1679678697683-5f0fd9c54c5f?auto=format&fit=crop&w=512&q=80',
                  height: 200,
                ),
              ),

            const Divider(height: 40),

            // Task List
            const Text("Task List", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const Text("Mark tasks as completed by checking the boxes.\n"),
            for (int i = 0; i < _taskCompleted.length; i++)
              CheckboxListTile(
                value: _taskCompleted[i],
                title: Text(
                  "Task ${i + 1}: ${['Buy groceries', 'Finish report', 'Call mom'][i]}",
                  style: TextStyle(
                    decoration: _taskCompleted[i] ? TextDecoration.lineThrough : null,
                  ),
                ),
                onChanged: (val) => setState(() => _taskCompleted[i] = val!),
              ),
          ],
        ),
      ),
    );
  }
}
