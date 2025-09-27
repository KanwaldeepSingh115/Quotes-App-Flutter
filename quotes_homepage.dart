import 'package:flutter/material.dart';
import 'quotes_screen1.dart';

class QuotesHome extends StatefulWidget {
const QuotesHome({super.key});

@override
State<QuotesHome> createState() => _QuotesHomeState();
}

class _QuotesHomeState extends State<QuotesHome> {
String _selectedLang = "en";
String _selectedTag = "motivation";

final List<Map<String, String>> languages = [
{"code": "en", "name": "English"},
{"code": "hi", "name": "Hindi"},
{"code": "es", "name": "Spanish"},
{"code": "fr", "name": "French"},
];

final List<String> tags = [
"motivation",
"life",
"love",
"success",
"happiness",
"friendship",
];

@override
Widget build(BuildContext context) {
return Scaffold(
body: Container(
decoration: const BoxDecoration(
image: DecorationImage(
image: AssetImage("assets/bgimage.jpg"),
fit: BoxFit.cover,
),
),
child: Center(
child: Padding(
padding: const EdgeInsets.all(20.0),
child: Column(
mainAxisAlignment: MainAxisAlignment.center,
crossAxisAlignment: CrossAxisAlignment.stretch,
children: [
const Text(
"Welcome to Quotes App",
textAlign: TextAlign.center,
style: TextStyle(
fontSize: 24,
fontWeight: FontWeight.bold,
color: Colors.teal,
),
),
const SizedBox(height: 30),
            // 🔹 Language Dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedLang,
                  items: languages.map((lang) {
                    return DropdownMenuItem<String>(
                      value: lang["code"],
                      child: Text(lang["name"]!),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedLang = value!;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 🔹 Tags Dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.8),
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedTag,
                  items: tags.map((tag) {
                    return DropdownMenuItem<String>(
                      value: tag,
                      child: Text(tag),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedTag = value!;
                    });
                  },
                ),
              ),
            ),
            const SizedBox(height: 40),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => QuotesScreen1(
                      language: _selectedLang,
                      tag: _selectedTag,
                    ),
                  ),
                );
              },
              child: const Text(
                "Show Quotes",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  ),
);


}
}
