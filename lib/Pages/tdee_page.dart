import 'package:flutter/material.dart';

import '../WidgetsCustom/custom_text_field.dart';
import 'home_page.dart';

class TdeePage extends StatefulWidget {
  const TdeePage({super.key});

  @override
  State<TdeePage> createState() => _TdeePageState();
}

class _TdeePageState extends State<TdeePage> {
  final TextEditingController bmrController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  String? selectedActivity;
  double tdeeResult = 0.0;
  bool _isCalculating = false;

  double tdeeCalculate(double bmrVal) {
    final activityFactor = getActivityFactory();
    return bmrVal * activityFactor;
  }

  void clearResult() {
    setState(() {
      tdeeResult = 0.0;
      bmrController.clear();
      selectedActivity = null;
    });
  }

  double getActivityFactory() {
    switch (selectedActivity) {
      case 'sedentary':
        return 1.2;
      case 'light':
        return 1.375;
      case 'moderate':
        return 1.55;
      case 'high':
        return 1.725;
      case 'veryHigh':
        return 1.9;
      default:
        return 1.2;
    }
  }

  String getActivityDescription() {
    switch (selectedActivity) {
      case 'sedentary':
        return 'کار پشت میز، ورزش کم یا بدون ورزش';
      case 'light':
        return 'ورزش سبک ۱ تا ۳ روز در هفته';
      case 'moderate':
        return 'ورزش متوسط ۳ تا ۵ روز در هفته';
      case 'high':
        return 'ورزش سنگین ۶ تا ۷ روز در هفته';
      case 'veryHigh':
        return 'ورزش خیلی سنگین یا کار فیزیکی شدید روزانه';
      default:
        return '';
    }
  }

  IconData getActivityIcon() {
    switch (selectedActivity) {
      case 'sedentary':
        return Icons.chair;
      case 'light':
        return Icons.directions_walk;
      case 'moderate':
        return Icons.directions_run;
      case 'high':
        return Icons.fitness_center;
      case 'veryHigh':
        return Icons.local_fire_department;
      default:
        return Icons.sports_gymnastics;
    }
  }

  void _calculateTDEE() {
    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isCalculating = true;
      });

      // شبیه‌سازی پردازش برای انیمیشن بهتر
      Future.delayed(const Duration(milliseconds: 500), () {
        final double bmr = double.parse(bmrController.text);
        setState(() {
          tdeeResult = tdeeCalculate(bmr);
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
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
          color: Colors.white,
        ),
        centerTitle: true,
        backgroundColor: colorMainBar,
        title: const Text(
          'TDEE',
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

                // Dropdown سطح فعالیت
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
                          'سطح فعالیت روزانه',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          value: selectedActivity,
                          hint: const Text('انتخاب کنید'),
                          isExpanded: true,
                          icon: const Icon(Icons.keyboard_arrow_down_rounded),
                          borderRadius: BorderRadius.circular(12),
                          decoration: InputDecoration(
                            filled: true,
                            fillColor: Colors.grey.shade50,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: BorderSide(
                                color: Colors.grey.shade300,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                              borderSide: const BorderSide(
                                color: Color(0xff034970),
                                width: 2,
                              ),
                            ),
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 14,
                            ),
                          ),
                          items: const [
                            DropdownMenuItem(
                              value: 'sedentary',
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.chair,
                                    size: 20,
                                    color: Colors.grey,
                                  ),
                                  SizedBox(width: 8),
                                  Text('کم‌تحرک'),
                                ],
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'light',
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.directions_walk,
                                    size: 20,
                                    color: Colors.green,
                                  ),
                                  SizedBox(width: 8),
                                  Text('فعالیت کم'),
                                ],
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'moderate',
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.directions_run,
                                    size: 20,
                                    color: Colors.blue,
                                  ),
                                  SizedBox(width: 8),
                                  Text('متوسط'),
                                ],
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'high',
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.fitness_center,
                                    size: 20,
                                    color: Colors.orange,
                                  ),
                                  SizedBox(width: 8),
                                  Text('زیاد'),
                                ],
                              ),
                            ),
                            DropdownMenuItem(
                              value: 'veryHigh',
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.local_fire_department,
                                    size: 20,
                                    color: Colors.red,
                                  ),
                                  SizedBox(width: 8),
                                  Text('خیلی زیاد'),
                                ],
                              ),
                            ),
                          ],
                          onChanged: (value) {
                            setState(() {
                              selectedActivity = value;
                            });
                          },
                          validator: (value) {
                            if (value == null) {
                              return 'لطفاً سطح فعالیت را انتخاب کنید';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ),
                ),

                // نمایش توضیح سطح فعالیت انتخاب شده
                if (selectedActivity != null) ...[
                  const SizedBox(height: 12),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3F2FD),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFF2F6BFF).withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          getActivityIcon(),
                          color: const Color(0xFF2F6BFF),
                          size: 24,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            getActivityDescription(),
                            style: const TextStyle(
                              fontSize: 13,
                              color: Color(0xff034970),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],

                const SizedBox(height: 16),

                // TextField برای BMR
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
                          'BMR مقدار',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        // const SizedBox(height: 4),
                        // Text(
                        //   'مقدار BMR خود را از صفحه BMR کپی کنید',
                        //   style: TextStyle(
                        //     fontSize: 12,
                        //     color: Colors.grey.shade600,
                        //   ),
                        // ),
                        const SizedBox(height: 12),
                        CustomTextField(
                          controller: bmrController,
                          labelText: 'مقدار BMR',
                          hintText: 'مثلاً: 1500',
                          // prefixIcon: Icons.numbers,
                          suffixText: 'kcal/day',
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'لطفاً مقدار BMR را وارد کنید';
                            }
                            final bmr = double.tryParse(value);
                            if (bmr == null || bmr <= 0) {
                              return 'لطفاً یک عدد معتبر وارد کنید';
                            }
                            if (bmr < 500 || bmr > 5000) {
                              return 'مقدار BMR باید بین 500 تا 5000 باشد';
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
                  onPressed: _isCalculating ? null : _calculateTDEE,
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
                    _isCalculating ? 'در حال محاسبه...' : 'محاسبه TDEE',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2F6BFF),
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
                if (tdeeResult > 0.0) ...[
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    color: const Color(0xFF2F6BFF),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.local_fire_department,
                            color: Colors.white,
                            size: 48,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'TDEE شما',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${tdeeResult.toStringAsFixed(0)} kcal',
                            style: const TextStyle(
                              fontSize: 42,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'کالری روزانه مورد نیاز شما',
                            style: TextStyle(
                              color: Colors.white.withOpacity(0.9),
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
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
                      foregroundColor: const Color(0xFF2F6BFF),
                      side: const BorderSide(
                        color: Color(0xFF2F6BFF),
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

  @override
  void dispose() {
    bmrController.dispose();
    super.dispose();
  }
}
