import 'package:flutter/material.dart';

import '../WidgetsCustom/custom_text_field.dart';
import 'home_page.dart';

class BmrPage extends StatefulWidget {
  const BmrPage({super.key});

  @override
  State<BmrPage> createState() => _BmrPageState();
}

class GenderCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool selected;
  final Color selectedColor;
  final VoidCallback onTap;

  const GenderCard({
    super.key,
    required this.title,
    required this.icon,
    required this.selected,
    required this.selectedColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOut,
      decoration: BoxDecoration(
        color: selected
            ? selectedColor.withOpacity(0.15)
            : Colors.grey.shade100,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          width: 1.5,
          color: selected ? selectedColor : Colors.grey.shade300,
        ),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: selectedColor.withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16),
            child: Column(
              children: [
                Icon(
                  icon,
                  size: 30,
                  color: selected ? selectedColor : Colors.grey.shade600,
                ),
                const SizedBox(height: 8),
                Text(
                  title,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: selected ? selectedColor : Colors.grey.shade800,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _BmrPageState extends State<BmrPage> {
  final TextEditingController heightController = TextEditingController();
  final TextEditingController weightController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  double bmrResult = 0.0;
  String? selectedGender;
  bool _isCalculating = false;

  void calculateBmr({
    required double height,
    required double weight,
    required double age,
  }) {
    final double bmr;
    if (selectedGender == 'Male') {
      bmr = (10 * weight) + (6.25 * height) - (5 * age) + 5;
    } else {
      bmr = (10 * weight) + (6.25 * height) - (5 * age) - 161;
    }
    setState(() {
      bmrResult = bmr;
    });
  }

  void clearResult() {
    setState(() {
      bmrResult = 0.0;
      selectedGender = null;
      heightController.clear();
      weightController.clear();
      ageController.clear();
    });
  }

  void _calculateBMR() {
    if (selectedGender == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('لطفاً جنسیت خود را انتخاب کنید'),
          backgroundColor: Colors.red,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(10)),
          ),
        ),
      );
      return;
    }

    if (_formKey.currentState?.validate() ?? false) {
      setState(() {
        _isCalculating = true;
      });

      Future.delayed(const Duration(milliseconds: 500), () {
        calculateBmr(
          weight: double.parse(weightController.text),
          height: double.parse(heightController.text),
          age: double.parse(ageController.text),
        );
        setState(() {
          _isCalculating = false;
        });
        FocusManager.instance.primaryFocus?.unfocus();
      });
    }
  }

  String _getBMRExplanation(double bmr) {
    return 'BMR (متابولیسم پایه) مقدار کالری‌ای است که بدن شما در حالت استراحت کامل برای حفظ عملکردهای حیاتی مانند تنفس، گردش خون و تنظیم دمای بدن مصرف می‌کند.';
  }

  Color _getBMRColor(double bmr) {
    // محدوده‌های تقریبی BMR بر اساس جنسیت و سن
    if (selectedGender == 'Male') {
      if (bmr < 1400) return Colors.blue;
      if (bmr < 1800) return Colors.green;
      if (bmr < 2200) return Colors.orange;
      return Colors.red;
    } else {
      if (bmr < 1200) return Colors.blue;
      if (bmr < 1600) return Colors.green;
      if (bmr < 2000) return Colors.orange;
      return Colors.red;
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
          'محاسبه BMR',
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
                    height: 150,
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

                // کارت انتخاب جنسیت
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
                          'جنسیت',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: GenderCard(
                                title: "مرد",
                                icon: Icons.male,
                                selected: selectedGender == 'Male',
                                selectedColor: const Color(0xFF082B81),
                                onTap: () {
                                  setState(() {
                                    selectedGender = 'Male';
                                  });
                                },
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: GenderCard(
                                title: "زن",
                                icon: Icons.female,
                                selected: selectedGender == 'Female',
                                selectedColor: const Color(0xFFE32941),
                                onTap: () {
                                  setState(() {
                                    selectedGender = 'Female';
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // کارت ورودی قد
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
                          controller: ageController,
                          labelText: 'سن',
                          hintText: 'مثلاً: 25',
                          prefixIcon: Icons.cake,
                          suffixText: 'سال',
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'لطفاً سن را وارد کنید';
                            }
                            final age = int.tryParse(value);
                            if (age == null || age <= 0) {
                              return 'لطفاً یک عدد معتبر وارد کنید';
                            }
                            if (age < 10 || age > 120) {
                              return 'سن باید بین 10 تا 120 سال باشد';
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
                  onPressed: _isCalculating ? null : _calculateBMR,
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
                    _isCalculating ? 'در حال محاسبه...' : 'محاسبه BMR',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF082B81),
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
                if (bmrResult > 0.0) ...[
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    color: _getBMRColor(bmrResult),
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
                            'BMR شما',
                            style: TextStyle(color: Colors.white, fontSize: 16),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${bmrResult.toStringAsFixed(0)} kcal',
                            style: const TextStyle(
                              fontSize: 42,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'کالری مصرفی بدن در حالت استراحت',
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

                  // توضیح BMR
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
                              color: const Color(0xFF082B81),
                              size: 20,
                            ),
                            const SizedBox(width: 8),
                            const Text(
                              'درباره BMR',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF082B81),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          _getBMRExplanation(bmrResult),
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.grey.shade700,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF082B81).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.lightbulb_outline,
                                color: const Color(0xFF082B81),
                                size: 18,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'برای محاسبه TDEE، این عدد را به صفحه TDEE ببرید',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: const Color(0xFF082B81),
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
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
                      foregroundColor: const Color(0xFF082B81),
                      side: const BorderSide(
                        color: Color(0xFF082B81),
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
    heightController.dispose();
    weightController.dispose();
    ageController.dispose();
    super.dispose();
  }
}
