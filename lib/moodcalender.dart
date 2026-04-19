import 'package:flutter/material.dart';
import 'package:moodcalender/colors.dart';
import 'package:moodcalender/widgets/color_theme.dart';
import 'package:moodcalender/widgets/mood_box.dart';

class Moodcalender extends StatelessWidget {
  const Moodcalender({super.key});

  Widget _buildNumberColumn() {
    return Column(
      children: [
        const SizedBox(height: 25), 
        ...List.generate(31, (index) => Container(
          height: 22,
          margin: const EdgeInsets.only(bottom: 4),
          alignment: Alignment.centerRight,
          child: Text('${index + 1}', style: const TextStyle(fontSize: 10, color: Colors.grey)),
        )),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // මාස සඳහා එකිනෙකට වෙනස් Unique Names ලබා දීම
    final List<String> months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun", "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Mood Tracker", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 3,
                childAspectRatio: 3,
                children: [
                  MoodItem(amazingColor, "Amazing"),
                  MoodItem(happyColor, "Happy"),
                  MoodItem(neutralColor, "Normal"),
                  MoodItem(sadColor, "Sad"),
                  MoodItem(angryColor, "Angry"),
                  MoodItem(anxiousColor, "Anxious"),
                ],
              ),
              const SizedBox(height: 30),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildNumberColumn(),
                    const SizedBox(width: 10),
                    ...months.map((m) => Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: MoodBox(month: m),
                    )).toList(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}