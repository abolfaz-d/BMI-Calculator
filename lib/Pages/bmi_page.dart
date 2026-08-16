import 'package:flutter/material.dart';

import '../WidgetsCustom/custom_text_field.dart';
import 'home_page.dart';

class BmiPage extends StatefulWidget {
  const BmiPage({super.key});
  @override
  State<BmiPage> createState() => _BmiPageState();
}

class _BmiPageState extends State<BmiPage> {
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  double bmiResult = 0.0;
  bool _isCalculating = false;

  void calculateBMI({required double weight, required double height}) {
    final double heightInMeters = height / 100;
    final double bmi = weight / (heightInMeters * heightInMeters);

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

  String _getBMICategory(double bmi) {
    if (bmi < 1) {
      return '';
    } else if (bmi < 18.5) {
      return 'کمبود وزن';
    } else if (bmi < 25) {
      return 'وزن طبیعی';
    } else if (bmi < 30) {
      return 'اضافه وزن';
    } else if (bmi < 35) {
      return 'چاقی درجه ۱';
    } else if (bmi < 40) {
      return 'چاقی درجه ۲';
    } else {
      return 'چاقی درجه ۳';
    }
  }

  Color _getBMIColor(double bmi) {
    if (bmi < 18.5) {
      return Colors.blue;
    } else if (bmi < 25) {
      return Colors.green;
    } else if (bmi < 30) {
      return Colors.orange;
    } else {
      return Colors.red;
    }
  }

  IconData _getBMIIcon(double bmi) {
    if (bmi < 18.5) {
      return Icons.trending_down;
    } else if (bmi < 25) {
      return Icons.check_circle;
    } else if (bmi < 30) {
      return Icons.trending_up;
    } else {
      return Icons.warning;
    }
  }

  String _getBMIAdvice(double bmi) {
    if (bmi < 18.5) {
      return 'شما نیاز به افزایش وزن دارید. با یک متخصص تغذیه مشورت کنید و رژیم غذایی متعادل با کالری بیشتر داشته باشید.';
    } else if (bmi < 25) {
      return 'تبریک! وزن شما در محدوده طبیعی است. با حفظ رژیم غذایی سالم و ورزش منظم، این وضعیت را حفظ کنید.';
    } else if (bmi < 30) {
      return 'شما اضافه وزن دارید. با کاهش مصرف کالری و افزایش فعالیت بدنی می‌توانید به وزن ایده‌آل برسید.';
    } else if (bmi < 35) {
      return 'شما دچار چاقی درجه ۱ هستید. توصیه می‌شود با یک پزشک یا متخصص تغذیه مشورت کنید.';
    } else if (bmi < 40) {
      return 'شما دچار چاقی درجه ۲ هستید. این وضعیت می‌تواند خطرات جدی برای سلامتی داشته باشد. حتماً با پزشک مشورت کنید.';
    } else {
      return 'شما دچار چاقی درجه ۳ (چاقی مفرط) هستید. این وضعیت نیاز به مداخله پزشکی فوری دارد.';
    }
  }

  void _calculateBMI() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isCalculating = true;
      });

      Future.delayed(const Duration(milliseconds: 500), () {
        calculateBMI(
          weight: double.parse(weightController.text),
          height: double.parse(heightController.text),
        );
        setState(() {
          _isCalculating = false;
        });
        FocusManager.instance.primaryFocus?.unfocus();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
        ),
        centerTitle: true,
        backgroundColor: colorMainBar,
        title: const Text(
          'BMI',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),
      backgroundColor: colorMainBody,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // تصویر
                Center(
                  child: Image.asset(
                    'images/a2.png',
                    height: 200,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        height: 120,
                        width: 120,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade200,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.calculate,
                          size: 60,
                          color: Colors.grey,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 24),

                // کارت ورودی‌ها
                Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'اطلاعات بدنی',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),

                        CustomTextField(
                          controller: weightController,
                          labelText: 'وزن',
                          hintText: 'مثلاً: 70',
                          prefixIcon: Icons.monitor_weight,
                          suffixText: 'kg',
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'لطفاً وزن را وارد کنید';
                            }
                            final weight = double.tryParse(value);
                            if (weight == null || weight <= 0) {
                              return 'لطفاً یک عدد معتبر وارد کنید';
                            }
                            if (weight < 20 || weight > 300) {
                              return 'وزن باید بین 20 تا 300 کیلوگرم باشد';
                            }
                            return null;
                          },
                        ),

                        const SizedBox(height: 12),

                        CustomTextField(
                          controller: heightController,
                          labelText: 'قد',
                          hintText: 'مثلاً: 175',
                          prefixIcon: Icons.height,
                          suffixText: 'cm',
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'لطفاً قد را وارد کنید';
                            }
                            final height = double.tryParse(value);
                            if (height == null || height <= 0) {
                              return 'لطفاً یک عدد معتبر وارد کنید';
                            }
                            if (height < 50 || height > 250) {
                              return 'قد باید بین 50 تا 250 سانتی‌متر باشد';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // دکمه محاسبه
                ElevatedButton.icon(
                  onPressed: _isCalculating ? null : _calculateBMI,
                  icon: _isCalculating
                      ? const SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          ),
                        )
                      : const Icon(Icons.calculate),
                  label: Text(
                    _isCalculating ? 'در حال محاسبه...' : 'محاسبه BMI',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: colorMainBar,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 3,
                  ),
                ),

                const SizedBox(height: 24),

                // نمایش نتیجه
                if (bmiResult > 0.0) ...[
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    color: _getBMIColor(bmiResult),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          Icon(
                            _getBMIIcon(bmiResult),
                            color: Colors.white,
                            size: 48,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'BMI شما',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            bmiResult.toStringAsFixed(1),
                            style: const TextStyle(
                              fontSize: 42,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _getBMICategory(bmiResult),
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.95),
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // توضیحات و توصیه‌ها
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.grey.shade200),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.info_outline,
                              color: _getBMIColor(bmiResult),
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'توصیه‌ها',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: _getBMIColor(bmiResult),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          _getBMIAdvice(bmiResult),
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade700,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // نمایش تصویر مرتبط
                        Center(
                          child: Image.asset(
                            _getBMIImagePath(bmiResult),
                            width: 150,
                            height: 150,
                            fit: BoxFit.contain,
                            errorBuilder: (context, error, stackTrace) {
                              return Icon(
                                _getBMIIcon(bmiResult),
                                size: 80,
                                color: _getBMIColor(bmiResult).withOpacity(0.3),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // دکمه پاک کردن
                  OutlinedButton.icon(
                    onPressed: clearResult,
                    icon: const Icon(Icons.refresh),
                    label: const Text(
                      'محاسبه مجدد',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colorMainBar,
                      side: const BorderSide(
                        color: Color(0xff023047),
                        width: 2,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _getBMIImagePath(double bmi) {
    if (bmi < 18.5) {
      return 'images/skiny.jpg';
    } else if (bmi < 25) {
      return 'images/normal.jpg';
    } else if (bmi < 30) {
      return 'images/over.jpg';
    } else {
      return 'images/fat.png';
    }
  }

  @override
  void dispose() {
    heightController.dispose();
    weightController.dispose();
    super.dispose();
  }
}
