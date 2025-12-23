import 'package:flutter/material.dart';

class AddHerScreen extends StatelessWidget {
  const AddHerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6FAF7),
      appBar: AppBar(
        title: const Text('Add Her'),
        backgroundColor: const Color(0xFF0FA958),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Name Field
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: "Her Name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Birthday Field
            TextField(
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: "Her Birthday",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                suffixIcon: const Icon(Icons.calendar_today),
              ),
            ),
            const SizedBox(height: 10),

            // Tags Grid
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: const [
                Chip(label: Text("#Foodie")),
                Chip(label: Text("#Romantic")),
                Chip(label: Text("#Introvert")),
                Chip(label: Text("#Extrovert")),
                Chip(label: Text("#Adventurous")),
                Chip(label: Text("#Creative")),
                Chip(label: Text("#Techie")),
                Chip(label: Text("#Fitness")),
                Chip(label: Text("#Traveler")),
                Chip(label: Text("#Bookworm")),
              ],
            ),
            const SizedBox(height: 20),

            // Continue Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0FA958),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  // Navigate to Home Screen
                  Navigator.pushNamed(context, '/home');
                },
                child: const Text("Continue"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
