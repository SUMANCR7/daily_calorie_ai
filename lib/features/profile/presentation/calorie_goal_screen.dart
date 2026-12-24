
import 'package:daily_calorie_ai/features/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

class CalorieGoalScreen extends StatefulWidget {
  const CalorieGoalScreen({super.key});

  @override
  State<CalorieGoalScreen> createState() =>
      _CalorieGoalScreenState();
}

class _CalorieGoalScreenState extends State<CalorieGoalScreen> {
  final _formKey = GlobalKey<FormState>();

  final AuthController authController = Get.find<AuthController>();

  final ageController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();

  String selectedGender = 'Male';
  String selectedActivity = 'Sedentary';
  String selectedGoal = 'Maintain Weight';

  @override
  void dispose() {
    ageController.dispose();
    heightController.dispose();
    weightController.dispose();
    super.dispose();
  }

  // Add Calculator

  Future<void> calculateCalorieGoal()async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final age = int.parse(ageController.text);
    final height = double.parse(heightController.text);
    final weight = double.parse(weightController.text);

    double bmr;

    if (selectedGender == 'Male') {
      bmr = (10 * weight) + (6.25 * height) - (5 * age) + 5;
    } else {
      bmr = (10 * weight) + (6.25 * height) - (5 * age) - 161;
    }

    double activityMultiplier;

    switch (selectedActivity) {
      case 'Lightly Active':
        activityMultiplier = 1.375;
        break;
      case 'Moderately Active':
        activityMultiplier = 1.55;
        break;
      case 'Very Active':
        activityMultiplier = 1.725;
        break;
      case 'Extra Active':
        activityMultiplier = 1.9;
        break;
      default:
        activityMultiplier = 1.2;
    }

    final tdee = bmr * activityMultiplier;

    double calorieTarget;

    switch (selectedGoal) {
      case 'Lose Weight':
        calorieTarget = tdee - 300;
        break;
      case 'Gain Weight':
        calorieTarget = tdee + 250;
        break;
      default:
        calorieTarget = tdee;
    }

    final target = calorieTarget.round();

    final isSaved = await authController.savePersonalizedCalorieGoal(
      age: age,
      gender: selectedGender,
      heightCm: height,
      weightKg: weight,
      activityLevel: selectedActivity,
      goal: selectedGoal,
      dailyCalorieTarget: target,
    );

    if (!mounted) return;

    if (!isSaved) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            authController.errorMessage.value,
          ),
        ),
      );
      return;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Your Daily Calorie Goal'),
          content: Text(
            'Your estimated daily calorie target is $target kcal.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Personalized Calorie Goal'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Your Personal Details',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              _buildTextField(
                controller: ageController,
                label: 'Age',
                hint: 'Enter your age',
              ),

              _buildTextField(
                controller: heightController,
                label: 'Height (cm)',
                hint: 'Enter your height',
              ),

              _buildTextField(
                controller: weightController,
                label: 'Weight (kg)',
                hint: 'Enter your weight',
              ),

              const SizedBox(height: 20),

              const Text(
                'Gender',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              DropdownButtonFormField<String>(
                value: selectedGender,
                items: ['Male', 'Female']
                    .map((gender) => DropdownMenuItem(
                  value: gender,
                  child: Text(gender),
                ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedGender = value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              const Text(
                'Activity Level',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              DropdownButtonFormField<String>(
                value: selectedActivity,
                items: [
                  'Sedentary',
                  'Lightly Active',
                  'Moderately Active',
                  'Very Active',
                  'Extra Active',
                ]
                    .map((activity) => DropdownMenuItem(
                  value: activity,
                  child: Text(activity),
                ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedActivity = value!;
                  });
                },
              ),

              const SizedBox(height: 20),

              const Text(
                'Your Goal',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),

              DropdownButtonFormField<String>(
                value: selectedGoal,
                items: [
                  'Lose Weight',
                  'Maintain Weight',
                  'Gain Weight',
                ]
                    .map((goal) => DropdownMenuItem(
                  value: goal,
                  child: Text(goal),
                ))
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    selectedGoal = value!;
                  });
                },
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: calculateCalorieGoal,
                  child: const Text('Calculate Calorie Goal'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextFormField(
        controller: controller,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: const OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter $label';
          }

          if (double.tryParse(value) == null ||
              double.parse(value) <= 0) {
            return 'Please enter a valid $label';
          }

          return null;
        },
      ),
    );
  }
}
