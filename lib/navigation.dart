import 'package:flutter/material.dart';
import 'package:bmiproject/homepage.dart';
import 'package:bmiproject/bmr_page.dart';
import 'package:bmiproject/water_intake.dart';
import 'package:bmiproject/calorie_tracker.dart';
import 'package:bmiproject/workout_plans.dart';
import 'package:bmiproject/goal_settings.dart';
import 'package:animate_do/animate_do.dart';

class NavigationPage extends StatelessWidget {
  final List<Map<String, dynamic>> options = [
    {"title": "BMI Calculator", "image": "images/bmi.png", "page": Homep()},
    {"title": "BMR Calculator", "image": "images/bmr.png", "page": BmrPage()},
    {"title": "Water Intake Reminder", "image": "images/water.png", "page": WaterIntake()},
    {"title": "Calorie & Nutrition Tracker", "image": "images/calories.png", "page": CalorieTracker()},
    {"title": "Workout & Exercise Plans", "image": "images/workout.png", "page": WorkoutPlans()},
    {"title": "Goal Settings", "image": "images/goals.png", "page": GoalSettings()},
  ];

   NavigationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("RowNova Dashboard"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: options.asMap().entries.map((entry) {
              int index = entry.key;
              var option = entry.value;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 12.0),
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => option['page']),
                    );
                  },
                  child: index % 2 == 0
                      ? SlideInRight(
                    duration: Duration(milliseconds: 500 + (index * 200)),
                    child: _buildOption(option),
                  )
                      : SlideInLeft(
                    duration: Duration(milliseconds: 500 + (index * 200)),
                    child: _buildOption(option),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }

  Widget _buildOption(Map<String, dynamic> option) {
    return Container(
      height: 150, // Bigger container height
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 6,
            offset: Offset(4, 4),
          )
        ],
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Image.asset(
              option['image'],
              width: 120, // Bigger image
              height: 120,
              fit: BoxFit.contain, // Ensures image fills its space nicely
            ),
          ),
          Expanded(
            child: Text(
              option['title'],
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
