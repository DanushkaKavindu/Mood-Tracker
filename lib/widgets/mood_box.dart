import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:moodcalender/colors.dart';

class MoodBox extends StatefulWidget {
  final String month;
  const MoodBox({super.key, required this.month});

  @override
  State<MoodBox> createState() => _MoodBoxState();
}

class _MoodBoxState extends State<MoodBox> {
  List<Color> dayColors = List.generate(31, (index) => boxColor);

  final List<Map<String, dynamic>> moodOptions = [
    {"name": "Amazing", "color": amazingColor},
    {"name": "Happy", "color": happyColor},
    {"name": "Normal", "color": neutralColor},
    {"name": "Sad", "color": sadColor},
    {"name": "Angry", "color": angryColor},
    {"name": "Anxious", "color": anxiousColor},
  ];

  @override
  void initState() {
    super.initState();
    _loadSavedData();
  }

  Future<void> _loadSavedData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      for (int i = 0; i < 31; i++) {
        // Unique Key එකක් ලෙස Month Name භාවිතා කරයි
        int? colorValue = prefs.getInt('${widget.month}_day_$i');
        if (colorValue != null) {
          dayColors[i] = Color(colorValue);
        }
      }
    });
  }

  Future<void> _saveData(int index, Color color) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('${widget.month}_day_$index', color.value);
  }

  void _showMoodSelector(int index) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("${widget.month} - Day ${index + 1}", 
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 15),
              ...moodOptions.map((mood) => ListTile(
                leading: Container(
                  width: 20, height: 20,
                  decoration: BoxDecoration(color: mood['color'], shape: BoxShape.circle),
                ),
                title: Text(mood['name']),
                onTap: () {
                  setState(() {
                    dayColors[index] = mood['color'];
                  });
                  _saveData(index, mood['color']);
                  Navigator.pop(context);
                },
              )).toList(),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // මෙතැනදී පෙන්වන්නේ මාසයේ මුල් අකුර පමණයි (උදා: Jan -> J, Jun -> J)
        Text(widget.month[0], style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        ...List.generate(31, (index) => GestureDetector(
          onTap: () => _showMoodSelector(index),
          child: Container(
            width: 22,
            height: 22,
            margin: const EdgeInsets.only(bottom: 4),
            decoration: BoxDecoration(
              color: dayColors[index],
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        )),
      ],
    );
  }
}