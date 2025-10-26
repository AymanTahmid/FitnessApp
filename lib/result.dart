import 'package:flutter/material.dart';
class resultbmi extends StatelessWidget {
  final double height;
  final double weight;

  const resultbmi({super.key, required this.height, required this.weight});

  /// Function to calculate BMI
  double calculateBMI() {
    double heightInMeters = height / 100; // Convert height from cm to meters
    return weight / (heightInMeters * heightInMeters);
  }

  /// Function to determine BMI category
  String getBMICategory(double bmi) {
    if (bmi < 18.5) {
      return "Underweight";
    } else if (bmi >= 18.5 && bmi < 24.9) {
      return "Normal Weight";
    } else if (bmi >= 25 && bmi < 29.9) {
      return "Overweight";
    } else {
      return "Obese";
    }
  }

  @override
  Widget build(BuildContext context) {
    double bmi = calculateBMI();
    String category = getBMICategory(bmi);

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("BMI Result"),
        backgroundColor: Colors.blueGrey[100],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Your BMI is:",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text(
              bmi.toStringAsFixed(2),
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.blueGrey),
            ),
            SizedBox(height: 20),
            Text(
              "Category: $category",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Colors.teal),
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // Go back to the input page
              },
              child: Text("Go Back"),
            ),
          ],
        ),
      ),
    );
  }
}
