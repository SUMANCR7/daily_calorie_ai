
import 'package:daily_calorie_ai/features/auth/presentation/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'add_food_screen.dart';
import 'controllers/food_diary_controller.dart';
import '../domain/entities/food_entry.dart';

class FoodDiaryScreen extends StatefulWidget {
  const FoodDiaryScreen({super.key});

  @override
  State<FoodDiaryScreen> createState() => _FoodDiaryScreenState();
}

class _FoodDiaryScreenState extends State<FoodDiaryScreen> {
  late final AuthController authController;

  late final FoodDiaryController controller;
  DateTime selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    controller = Get.find<FoodDiaryController>();
    controller.loadFoodEntries();
    authController = Get.find<AuthController>();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Food Diary',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(
              color: Color(0xFF16A36A),
            ),
          );
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(
            child: Text(controller.errorMessage.value),
          );
        }



        final selectedEntries = controller.foodEntries.where((food) {
          return food.loggedAt.year == selectedDate.year &&
              food.loggedAt.month == selectedDate.month &&
              food.loggedAt.day == selectedDate.day;
        }).toList();

        final totalCalories = selectedEntries.fold<double>(
          0,
              (total, food) => total + food.calories,
        );

        final dailyTarget =
            (authController.userProfile.value?['dailyCalorieTarget'] as num?)
                ?.toDouble() ??
                2000.0;

        final remainingCalories = dailyTarget - totalCalories;

        return SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
               Text( selectedDate.year == DateTime.now().year &&
                   selectedDate.month == DateTime.now().month &&
                   selectedDate.day == DateTime.now().day
                   ? "Today's Meals"
                   : "Meals History",
              ),
              const SizedBox(height: 6),
              Text(
                'Track everything you eat today.',
                style: TextStyle(color: Colors.grey.shade600),
              ),
              const SizedBox(height: 24),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Date: ${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final pickedDate = await showDatePicker(
                        context: context,
                        initialDate: selectedDate,
                        firstDate: DateTime(2020),
                        lastDate: DateTime.now(),
                      );

                      if (pickedDate != null) {
                        setState(() {
                          selectedDate = pickedDate;
                        });
                      }
                    },
                    icon: const Icon(Icons.calendar_month),
                    label: const Text('Choose Date'),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Daily calorie summary
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF16A36A),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Total Calories Consumed',
                      style: TextStyle(color: Colors.white),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      'Daily Goal: ${dailyTarget.toStringAsFixed(0)} kcal',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 10),
                    Text(
                      '${totalCalories.toStringAsFixed(0)} kcal',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      remainingCalories >= 0
                          ? '${remainingCalories.toStringAsFixed(0)} kcal remaining'
                          : '${remainingCalories.abs().toStringAsFixed(0)} kcal over target',
                      style: const TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              _buildMealSection(
                'Breakfast',
                selectedEntries.where((e) => e.mealType == 'Breakfast').toList(),
                Icons.egg_alt,
              ),

              const SizedBox(height: 24),

              _buildMealSection(
                'Lunch',
                selectedEntries.where((e) => e.mealType == 'Lunch').toList(),
                Icons.rice_bowl,
              ),

              const SizedBox(height: 24),

              _buildMealSection(
                'Dinner',
                selectedEntries.where((e) => e.mealType == 'Dinner').toList(),
                Icons.dinner_dining,
              ),

              const SizedBox(height: 24),

              _buildMealSection(
                'Snacks',
                selectedEntries.where((e) => e.mealType == 'Snacks').toList(),
                Icons.apple,
              ),

              const SizedBox(height: 24),

              // Add food button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AddFoodScreen(),
                      ),
                    );

                    await controller.loadFoodEntries();
                  },
                  icon: const Icon(Icons.add),
                  label: const Text('Add Food'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF16A36A),
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildMealSection(
      String title,
      List<FoodEntry> foods,
      IconData icon,
      ) {
    final mealCalories = foods.fold<double>(
      0,
          (total, food) => total + food.calories,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              foods.isEmpty
                  ? 'No meals yet'
                  : '${mealCalories.toStringAsFixed(0)} kcal',
              style: const TextStyle(
                color: Color(0xFF16A36A),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),

        if (foods.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text(
              'No food added yet.',
              style: TextStyle(color: Colors.grey),
            ),
          ),

        ...foods.map((food) {
          return _buildFoodItem(food, icon);
        }),
      ],
    );
  }

  void _showDeleteConfirmation(FoodEntry food) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Delete Food?'),
          content: Text(
            'Are you sure you want to delete ${food.foodName}?',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(dialogContext);

                final success = await controller.deleteFoodEntry(
                  foodId: food.id!,
                );

                if (!mounted) return;

                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      success
                          ? 'Food deleted successfully!'
                          : controller.errorMessage.value,
                    ),
                  ),
                );
              },
              child: const Text(
                'Delete',
                style: TextStyle(color: Colors.red),
              ),
            ),
          ],
        );
      },
    );
  }


  Widget _buildFoodItem(FoodEntry food, IconData icon) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xFFE8F5EE),
          child: Icon(
            icon,
            color: const Color(0xFF16A36A),
          ),
        ),
        title: Text(
          food.foodName,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(food.quantity),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${food.calories.toStringAsFixed(0)} kcal',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
            IconButton(
              icon: const Icon(
                Icons.edit_outlined,
                color: Color(0xFF16A36A),
              ),
              onPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AddFoodScreen(
                      foodEntry: food,
                    ),
                  ),
                );

                await controller.loadFoodEntries();
              },
            ),
            IconButton(
              icon: const Icon(
                Icons.delete_outline,
                color: Colors.red,
              ),
              onPressed: () {
                _showDeleteConfirmation(food);
              },
            ),
          ],
        ),
      ),
    );
  }
}
