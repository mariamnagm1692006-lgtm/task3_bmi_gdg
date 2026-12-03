import 'package:flutter/material.dart';
import 'package:task3_bmi_gdg/models/bmi_model.dart';

class ResultScreen extends StatefulWidget {
  const ResultScreen({
    super.key,
    required this.isFemale,
    required this.height,
    required this.weight,
    required this.age,
  });
  final bool isFemale;
  final double height;
  final int weight;
  final int age;

  @override
  State<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends State<ResultScreen> {
  late BmiModel result = BmiModel(
    age: widget.age,
    isFemale: widget.isFemale,
    hight: widget.height,
    weight: widget.weight,
  );
  late double calculateResult = result.calculateBmi;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1C2135),

      appBar: AppBar(
        title: Text(
          "BMI Calculator",
          style: TextStyle(
            color: Colors.white,
            fontSize: 25,
            fontWeight: .w600,
          ),
        ),
        backgroundColor: Color(0xff24263B),
        centerTitle: true,
        toolbarHeight: 50,
      ),
      body: Padding(
        padding: const EdgeInsets.all(22.0),
        child: Column(
          crossAxisAlignment: .start,
          spacing: 20,
          children: [
            Text(
              "Your Result",
              style: TextStyle(
                fontWeight: .w700,
                fontSize: 40,
                color: Colors.white,
              ),
            ),

            Expanded(
              child: Container(
                width: double.infinity,

                decoration: BoxDecoration(
                  color: Color(0xff333244),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: .center,
                  spacing: 60,
                  children: [
                    Text(
                      calculateResult.toStringAsFixed(1),
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: .bold,
                        color: result.categoryColor,
                      ),
                    ),
                    Text(
                      result.calculateBmi.toStringAsFixed(1),
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: .bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      result.healthAdvice,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: .normal,
                        color: Color(0xff8B8C9E),
                      ),
                      textAlign: .center,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MaterialButton(
        onPressed: () {
          Navigator.pop(context);
        },
        color: Color(0xffE83D67),
        height: 100,
        child: Text(
          'Re - Calculate',
          style: TextStyle(
            color: Colors.white,
            fontSize: 40,
            fontWeight: .w600,
          ),
        ),
      ),
    );
  }
}
