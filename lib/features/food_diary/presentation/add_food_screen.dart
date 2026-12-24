import 'package:daily_calorie_ai/features/food_diary/domain/entities/food_entry.dart';
import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';

import 'controllers/food_diary_controller.dart';

class AddFoodScreen extends StatefulWidget {
  final FoodEntry? foodEntry;
  const AddFoodScreen({super.key, this.foodEntry});

  @override
  State<AddFoodScreen> createState() => _AddFoodScreenState();
}

class _AddFoodScreenState extends State<AddFoodScreen> {
  final _foodNameController = TextEditingController();
  final _caloriesController = TextEditingController();
  final _proteinController = TextEditingController();
  final _carbsController = TextEditingController();
  final _fatController = TextEditingController();
  final _quantityController = TextEditingController();
  final FoodDiaryController foodController = Get.find<FoodDiaryController>();

  final _formKey = GlobalKey<FormState>();

  String selectedMeal = 'Breakfast';

  @override
  void initState() {
    super.initState();

    if (widget.foodEntry != null) {
      final food = widget.foodEntry!;

      _foodNameController.text = food.foodName;
      _quantityController.text = food.quantity;
      _caloriesController.text = food.calories.toString();
      _proteinController.text = food.protein.toString();
      _carbsController.text = food.carbs.toString();
      _fatController.text = food.fat.toString();

      selectedMeal = food.mealType;
    }
  }

  @override
  void dispose() {
    _foodNameController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatController.dispose();
    _quantityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.foodEntry == null ? 'Add Food' : 'Edit Food'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Food Information',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              _buildTextField(
                controller: _foodNameController,
                label: 'Food Name',
                hint: 'e.g. Chicken, Rice, Egg',
              ),

              const SizedBox(height: 16),

              _buildTextField(
                controller: _quantityController,
                label: 'Quantity',
                hint: 'e.g. 1 plate, 2 pieces',
              ),

              const SizedBox(height: 24),

              const Text(
                'Select Meal Type',
                style: TextStyle(fontSize: 17, fontWeight: FontWeight.w600),
              ),

              const SizedBox(height: 12),

              DropdownButtonFormField<String>(
                value: selectedMeal,
                decoration: const InputDecoration(border: OutlineInputBorder()),
                items: ['Breakfast', 'Lunch', 'Dinner', 'Snacks'].map((meal) {
                  return DropdownMenuItem(value: meal, child: Text(meal));
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedMeal = value;
                    });
                  }
                },
              ),

              const SizedBox(height: 24),

              const Text(
                'Nutrition Information',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 16),

              _buildTextField(
                controller: _caloriesController,
                label: 'Calories (kcal)',
                hint: 'e.g. 250',
                isNumber: true,
              ),

              const SizedBox(height: 16),

              _buildTextField(
                controller: _proteinController,
                label: 'Protein (g)',
                hint: 'e.g. 20',
                isNumber: true,
              ),

              const SizedBox(height: 16),

              _buildTextField(
                controller: _carbsController,
                label: 'Carbs (g)',
                hint: 'e.g. 30',
                isNumber: true,
              ),

              const SizedBox(height: 16),

              _buildTextField(
                controller: _fatController,
                label: 'Fat (g)',
                hint: 'e.g. 10',
                isNumber: true,
              ),

              const SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton.icon(
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) {
                      return;
                    }

                    final success;

                    if (widget.foodEntry == null) {
                      // Add new food
                      success = await foodController.saveFood(
                        foodName: _foodNameController.text.trim(),
                        quantity: _quantityController.text.trim(),
                        mealType: selectedMeal,
                        calories: double.parse(_caloriesController.text.trim()),
                        protein: double.parse(_proteinController.text.trim()),
                        carbs: double.parse(_carbsController.text.trim()),
                        fat: double.parse(_fatController.text.trim()),
                      );
                    } else {
                      // Update existing food
                      final updatedFood = FoodEntry(
                        id: widget.foodEntry!.id,
                        foodName: _foodNameController.text.trim(),
                        quantity: _quantityController.text.trim(),
                        mealType: selectedMeal,
                        calories: double.parse(_caloriesController.text.trim()),
                        protein: double.parse(_proteinController.text.trim()),
                        carbs: double.parse(_carbsController.text.trim()),
                        fat: double.parse(_fatController.text.trim()),
                        loggedAt: widget.foodEntry!.loggedAt,
                      );

                      success = await foodController.updateFoodEntry(
                        foodEntry: updatedFood,
                      );
                    }

                    if (!mounted) return;

                    if (success) {
                      Navigator.pop(context);

                      ScaffoldMessenger.of(context).showSnackBar(
                         SnackBar(
                          content: Text(widget.foodEntry == null
                                ? 'Food saved successfully!'
                                : 'Food updated successfully!',
                          ),
                          backgroundColor: Color(0xFF16A36A),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(foodController.errorMessage.value),
                          backgroundColor: Colors.red,
                        ),
                      );
                    }
                  },
                  icon: Icon(
                    widget.foodEntry == null
                        ? Icons.save_outlined
                        : Icons.edit_outlined,
                  ),
                  label: Text(
                    widget.foodEntry == null ? 'Save Food' : 'Update Food',
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF16A36A),
                    foregroundColor: Colors.white,
                  ),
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
    bool isNumber = false,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber
          ? const TextInputType.numberWithOptions(decimal: true)
          : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return '$label is required';
        }

        if (isNumber) {
          final number = double.tryParse(value.trim());

          if (number == null || number < 0) {
            return 'Enter a valid number (0 or more)';
          }
        }

        return null;
      },
    );
  }
}
