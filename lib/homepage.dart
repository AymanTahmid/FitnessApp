import 'package:bmiproject/result.dart';
import 'package:flutter/material.dart';

class Homep extends StatefulWidget {
  const Homep({super.key});

  @override
  State<Homep> createState() => _HomepState();
}

class _HomepState extends State<Homep> {
  TextEditingController heightController = TextEditingController();
  TextEditingController weightController = TextEditingController();

  void submitdata() {
    double? height = double.tryParse(heightController.text);
    double? weight = double.tryParse(weightController.text);

    if (height != null && weight != null && height > 0 && weight > 0) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => resultbmi(height: height, weight: weight),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter valid height and weight!")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text("RowNova"),
        backgroundColor: Colors.blueGrey[200],
      ),
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background Image
          Image.asset(
            "images/bmi_bg.jpg", // Change to your image path
            fit: BoxFit.cover,
          ),

          // Semi-transparent overlay
          Container(
            color: Colors.black.withOpacity(0.3), // Adjust opacity for better visibility
          ),

          // Main Content
          Column(
            children: [
              SizedBox(height: 300),
              Container(
                height: 50,
                width: double.infinity,
                color: Colors.greenAccent.withOpacity(0.7), // Semi-transparent
                child: Center(
                  child: Text(
                    "BMI Calculator",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              Container(
                height: 142,
                width: double.infinity,
                padding: EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.blueGrey[200]?.withOpacity(0.8),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: heightController,
                      decoration: InputDecoration(
                        labelText: "Enter Your Height",
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.6),
                      ),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      controller: weightController,
                      decoration: InputDecoration(
                        labelText: "Enter Your Weight",
                        filled: true,
                        fillColor: Colors.white.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),
              Container(
                height: 80,
                width: double.infinity,
                alignment: Alignment.center,
                child: ElevatedButton(
                  onPressed: submitdata,
                  child: Text("Submit"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
