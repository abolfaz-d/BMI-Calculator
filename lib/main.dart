import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

var colorMainBar = Color(0xff023047);
var colorMainBody = Color(0xfff5f4f4);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',
      theme: ThemeData(primaryColor: colorMainBar),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  double bmiResult = 0.0;

  void calculateBMI({required double weight, required double height}) {
    final double bmi = weight / (height * height);

    setState(() {
      bmiResult = bmi;
    });
  }

  void clearResult() {
    setState(() {
      bmiResult = 0.0;
      heightController.clear();
      weightController.clear();
    });
  }

  String determineCategory({required double bmiResult}) {
    if (bmiResult < 1) {
      return '';
    } else if (bmiResult < 18.5) {
      return 'Underweight';
    } else if (bmiResult <= 24.9) {
      return 'Normal Weight';
    } else if (bmiResult <= 29.9) {
      return 'Overweight';
    } else if (bmiResult <= 34.9) {
      return 'Obesity Class I';
    } else if (bmiResult <= 39.9) {
      return 'Obesity Class II';
    } else {
      return 'Obesity Class III';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: colorMainBar,
        title: const Text(
          'BMI',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      backgroundColor: colorMainBody,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset('images/a2.png'),
              // Input fields and buttons
              TextField(
                controller: weightController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'وزن (کیلوگرم)',
                  labelStyle: TextStyle(fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              const SizedBox(height: 10.0),

              TextField(
                controller: heightController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'قد (متر)',
                  labelStyle: TextStyle(fontWeight: FontWeight.bold),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 20.0),
              ElevatedButton(
                onPressed: () {
                  if (weightController.text.isNotEmpty &&
                      heightController.text.isNotEmpty) {
                    calculateBMI(
                      weight: double.parse(weightController.text),
                      height: double.parse(heightController.text),
                    );
                    FocusManager.instance.primaryFocus?.unfocus();
                  }
                },
                child: const Text(
                  'محاسبه',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 20.0),
              bmiResult > 0.0
                  ? Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(10.0),
                      decoration: BoxDecoration(
                        color: Theme.of(context).primaryColor.withOpacity(0.3),
                        borderRadius: BorderRadius.circular(10.0),
                      ),
                      child: Column(
                        children: [
                          Text(
                            bmiResult.toStringAsFixed(2),
                            style: const TextStyle(fontSize: 35.0),
                          ),
                        ],
                      ),
                    )
                  : const SizedBox.shrink(),

              const SizedBox(height: 20.0),
              bmiResult > 0.0
                  ? ElevatedButton(
                      onPressed: () {
                        clearResult();
                      },
                      child: const Text(
                        'پاک کردن',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    )
                  : const SizedBox.shrink(),
              const SizedBox(height: 20.0),
              bmiResult > 0.0
                  ? ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            String message;
                            String imagePath;

                            if (bmiResult < 18.5) {
                              message = "شما کمبود وزن دارید";
                              imagePath = 'images/skiny.jpg';
                            } else if (bmiResult < 25) {
                              message = "وزن شما نرمال است";
                              imagePath = 'images/normal.jpg';
                            } else if (bmiResult < 30) {
                              message = "شما اضافه وزن داری";
                              imagePath = 'images/over.jpg';
                            } else {
                              message = "شما چاق هستید";
                              imagePath = 'images/fat.png';
                            }
                            return AlertDialog(
                              backgroundColor: Colors.white,
                              title: Text(
                                "نتیجه: ${bmiResult.toStringAsFixed(2)}",
                                style: TextStyle(fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                              ),
                              content: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Image.asset(
                                    imagePath,
                                    width: 150,
                                    height: 150,
                                    fit: BoxFit.contain,
                                  ),
                                  const SizedBox(height: 16),
                                  Text(
                                    message,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 17,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: colorMainBar,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 70,
                          vertical: 15,
                        ),
                      ),
                      child: const Text(
                        "آنالیز",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    )
                  : const SizedBox.shrink(),
            ],
          ),
        ),
      ),
    );
  }
}
