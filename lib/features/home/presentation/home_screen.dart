import 'package:daily_calorie_ai/features/food_analysis/presentation/screens/food_image_picker_screen.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../../auth/presentation/controllers/auth_controller.dart';
import '../../food_analysis/presentation/controllers/gemini_test_controller.dart';
import '../../food_diary/presentation/controllers/food_diary_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final AuthController authController;
  late final FoodDiaryController foodController;
  late final GeminiTestController geminiTestController;

  @override
  void initState() {
    super.initState();



    authController = Get.find<AuthController>();
    foodController = Get.find<FoodDiaryController>();

    foodController.loadFoodEntries();
    geminiTestController = Get.find<GeminiTestController>();
  }

  @override
  void dispose() {

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('DailyCal AI', style: TextStyle(fontWeight: .bold)),
        centerTitle: true,
        actions: [Icon(Icons.notifications_none), SizedBox(width: 16)],
      ),

      body: Obx(() {
        final today = DateTime.now();

        final todaysEntries = foodController.foodEntries.where((food) {
          return food.loggedAt.year == today.year &&
              food.loggedAt.month == today.month &&
              food.loggedAt.day == today.day;
        }).toList();

        // Total Calories
        final totalCalories = todaysEntries.fold<double>(
          0,
          (total, food) => total + food.calories,
        );

        // Total Protein
        final totalProtein = todaysEntries.fold<double>(
          0,
          (total, food) => total + food.protein,
        );

        // Total Carb
        final totalCarbs = todaysEntries.fold<double>(
          0,
          (total, food) => total + food.carbs,
        );

        // Total fat
        final totalFat = todaysEntries.fold<double>(
          0,
          (total, food) => total + food.fat,
        );

        final dailyTarget =
            (authController.userProfile.value?['dailyCalorieTarget'] as num?)
                ?.toDouble() ??
            2000.0;

        final remainingCalories = dailyTarget - totalCalories;

        final progress = dailyTarget > 0
            ? (totalCalories / dailyTarget).clamp(0.0, 1.0).toDouble()
            : 0.0;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello, Food Lover! 👋',
                style: TextStyle(fontSize: 24, fontWeight: .bold),
              ),
              SizedBox(height: 6),
              Text(
                'Track your nutrition and stay healthy.',
                style: TextStyle(color: Colors.grey),
              ),
              SizedBox(height: 24),

              // Daily calorie summary
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Color(0xFF16A36A),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Text(
                      'Daily Calories',
                      style: TextStyle(color: Colors.white, fontSize: 18),
                    ),
                    SizedBox(height: 16),
                    Text(
                      '${totalCalories.toStringAsFixed(0)} / ${dailyTarget.toStringAsFixed(0)} kcal',
                    ),
                    SizedBox(height: 16),
                    LinearProgressIndicator(
                      value: progress,
                      minHeight: 10,
                      backgroundColor: Colors.white24,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    SizedBox(height: 10),
                    Text(
                      remainingCalories >= 0
                          ? '${remainingCalories.toStringAsFixed(0)} kcal remaining'
                          : '${remainingCalories.abs().toStringAsFixed(0)} kcal over target',
                    ),
                  ],
                ),
              ),
              SizedBox(height: 28),

              Text(
                'Macronutrients',
                style: TextStyle(fontSize: 20, fontWeight: .bold),
              ),

              SizedBox(height: 16),

              Row(
                children: [
                  _buildMacroCard(
                    'Protein',
                    '${totalProtein.toStringAsFixed(0)}g',
                    Colors.blue,
                  ),
                  SizedBox(width: 10),
                  _buildMacroCard(
                    'Carbs',
                    '${totalCarbs.toStringAsFixed(0)}g',
                    Colors.orange,
                  ),
                  SizedBox(width: 10),
                  _buildMacroCard(
                    'Fat',
                    '${totalFat.toStringAsFixed(0)}g',
                    Colors.purple,
                  ),
                ],
              ),
              SizedBox(height: 28),

              // Food scanning button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Get.to(
                        () => FoodImagePickerScreen(),
                    );
                  },
                  icon: Icon(Icons.camera_alt),
                  label: Text('Scan Your Food with AI'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF16A36A),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),

              SizedBox(height: 20),

              Obx(() {
                final isLoading = geminiTestController.isLoading.value;
                final response = geminiTestController.response.value;
                final error = geminiTestController.errorMessage.value;

                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Gemini Connection Test',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isLoading
                              ? null
                              : () => geminiTestController.testGemini(),
                          child: isLoading
                              ? const CircularProgressIndicator()
                              : const Text('Test Gemini Connection'),
                        ),
                      ),

                      if (response.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        const Text(
                          'Gemini Response:',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        Text(response),
                      ],

                      if (error.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Text(
                          'Error: $error',
                          style: const TextStyle(color: Colors.red),
                        ),
                      ],
                    ],
                  ),
                );
              }),

              SizedBox(height: 28),

              Text(
                'Recent Meals',
                style: TextStyle(fontSize: 20, fontWeight: .bold),
              ),
              SizedBox(height: 16),

              if (foodController.foodEntries.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Text(
                      'No meals added yet.',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                )
              else
                ...foodController.foodEntries.take(5).map((food) {
                  return ListTile(
                    leading: CircleAvatar(
                      child: Icon(
                        food.mealType.toLowerCase() == 'breakfast'
                            ? Icons.breakfast_dining
                            : food.mealType.toLowerCase() == 'lunch'
                            ? Icons.lunch_dining
                            : food.mealType.toLowerCase() == 'dinner'
                            ? Icons.dinner_dining
                            : Icons.restaurant,
                      ),
                    ),
                    title: Text(food.foodName),
                    subtitle: Text(food.mealType),
                    trailing: Text('${food.calories.toStringAsFixed(0)} kcal'),
                  );
                }),
            ],
          ),
        );
      }),
    );
  }

  // Create a card for each macronutrient
  Widget _buildMacroCard(String title, String amount, Color color) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 18, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Text(title, style: TextStyle(color: Colors.grey)),
            SizedBox(height: 8),
            Text(
              amount,
              style: TextStyle(fontSize: 20, fontWeight: .bold, color: color),
            ),
          ],
        ),
      ),
    );
  }
}
