import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: FullFormExample(),
    debugShowCheckedModeBanner: false,
  ));
}

class FullFormExample extends StatefulWidget {
  @override
  State<FullFormExample> createState() => _FullFormExampleState();
}

class _FullFormExampleState extends State<FullFormExample> {
  // Text input controllers
  final nameController = TextEditingController();
  final rollController = TextEditingController();
  final feedbackController = TextEditingController();

  // Slider
  double rating = 5;

  // Dropdown
  String? selectedCategory;
  final categories = ['UI', 'Performance', 'Usability', 'Bug', 'Other'];

  // Single checkbox
  bool acceptedTerms = false;

  // CheckboxListTile options
  Map<String, bool> featuresLiked = {
    "Easy to Use": false,
    "Design": false,
    "Speed": false,
    "Support": false,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Complete Feedback Form'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            _buildTextField("Name", controller: nameController),
            SizedBox(height: 12),
            _buildTextField("Roll Number", controller: rollController),
            SizedBox(height: 12),
            _buildTextField("Enter your feedback...", controller: feedbackController, maxLines: 4),
            SizedBox(height: 24),

            // Rating
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Rate your experience"),
                Text(rating.toInt().toString()),
              ],
            ),
            Slider(
              value: rating,
              min: 1,
              max: 10,
              divisions: 9,
              activeColor: Colors.blue,
              onChanged: (value) => setState(() => rating = value),
            ),
            SizedBox(height: 16),

            // Dropdown
            DropdownButtonFormField<String>(
              value: selectedCategory,
              hint: Text("Select a category"),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
              items: categories
                  .map((category) => DropdownMenuItem(value: category, child: Text(category)))
                  .toList(),
              onChanged: (value) => setState(() => selectedCategory = value),
            ),
            SizedBox(height: 20),

            // Checkbox List Tile for feature selection
            Text("What features did you like?", style: TextStyle(fontWeight: FontWeight.bold)),
            ...featuresLiked.keys.map((feature) {
              return CheckboxListTile(
                title: Text(feature),
                value: featuresLiked[feature],
                onChanged: (value) {
                  setState(() {
                    featuresLiked[feature] = value!;
                  });
                },
              );
            }).toList(),
            SizedBox(height: 12),

            // Accept terms
            Row(
              children: [
                Checkbox(
                  value: acceptedTerms,
                  onChanged: (value) => setState(() => acceptedTerms = value!),
                ),
                Expanded(child: Text("I agree to the terms and conditions")),
              ],
            ),

            SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade200,
                minimumSize: Size(double.infinity, 50),
              ),
              onPressed: () {
                // Collecting data on submit
                print("Name: ${nameController.text}");
                print("Roll: ${rollController.text}");
                print("Feedback: ${feedbackController.text}");
                print("Rating: ${rating.toInt()}");
                print("Category: $selectedCategory");
                print("Accepted Terms: $acceptedTerms");

                print("Features Liked:");
                featuresLiked.forEach((key, value) {
                  if (value) print(" - $key");
                });

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text("Feedback submitted successfully!")),
                );
              },
              child: Text("Submit", style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(String hint, {int maxLines = 1, required TextEditingController controller}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.grey.shade100,
        contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}