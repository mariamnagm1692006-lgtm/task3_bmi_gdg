import 'package:flutter/material.dart';
import 'package:task3_bmi_gdg/screens/result_screen.dart';

import '../widget/gender_widget.dart';
import '../widget/info_user_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isFemale = true;
  double height = 150;
  int weight = 60;
  int age = 26;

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
        padding: const EdgeInsets.all(21.0),
        child: Column(
          spacing: 20,
          children: [
            Expanded(
              child: Row(
                spacing: 20,
                children: [
                  Expanded(
                    child: GenderWidget(
                      title: "Male",
                      icon: Icons.male,
                      isSelected: !isFemale,
                      onTap: () {
                        isFemale = false;
                        setState(() {});
                        print(isFemale);
                      },
                    ),
                  ),
                  Expanded(
                    child: GenderWidget(
                      title: "Female",
                      icon: Icons.female,
                      isSelected: isFemale,
                      onTap: () {
                        isFemale = true;
                        setState(() {});
                        print(isFemale);
                      },
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Color(0xff24263B),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisAlignment: .center,
                  spacing: 8,
                  children: [
                    Text(
                      "Height",
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: .w400,
                        color: Color(0xff8B8C9E),
                      ),
                    ),
                    Text.rich(
                      TextSpan(
                        text: height.toStringAsFixed(1),
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30,
                          fontWeight: .bold,
                        ),
                        children: [
                          TextSpan(
                            text: "cm",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: .w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Slider(
                      value: height,
                      onChanged: (value) {
                        height = value;
                        setState(() {});
                      },
                      max: 200,
                      min: 50,
                      inactiveColor: Color(0xff8B8C9E),
                      activeColor: Color(0xffE83D67),
                    ),
                  ],
                ),
              ),
            ),

            Expanded(
              child: Row(
                spacing: 20,
                children: [
                  Expanded(
                    child: InfoUserWidget(
                      title: 'Weight',
                      value: weight.toString(),
                      onPressedAdd: () {
                        if (weight > 0) {
                          weight++;
                          setState(() {});
                        }
                      },
                      onPressedRemove: () {
                        if (weight > 0) {
                          weight--;
                          setState(() {});
                        }
                      },
                    ),
                  ),
                  Expanded(
                    child: InfoUserWidget(
                      title: 'Age',
                      value: age.toString(),
                      onPressedAdd: () {
                        if (age >= 0) {
                          age++;
                          setState(() {});
                        }
                      },
                      onPressedRemove: () {
                        if (age > 0) {
                          age--;
                          setState(() {});
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MaterialButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ResultScreen(
                isFemale: isFemale,
                height: height,
                weight: weight,
                age: age,
              ),
            ),
          );
        },
        color: Color(0xffE83D67),
        height: 100,
        child: Text(
          'Calculate',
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
