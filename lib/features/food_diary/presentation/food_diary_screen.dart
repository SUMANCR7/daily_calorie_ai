import 'package:flutter/material.dart';

import 'add_food_screen.dart';

class FoodDiaryScreen extends StatelessWidget {
  const FoodDiaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Food Diary', style: TextStyle(fontWeight: .bold)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            // Today's date
            Text(
              "Today's Meals",
              style: TextStyle(fontSize: 24, fontWeight: .bold),
            ),
            SizedBox(height: 6),
            Text(
              'Track everything you eat today.',
              style: TextStyle(color: Colors.grey.shade600),
            ),
            SizedBox(height: 24),

            // Daily calorie summary
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Color(0xFF16A36A),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Total Calories Consumed',
                    style: TextStyle(color: Colors.white),
                  ),
                  SizedBox(height: 10),
                  Text(
                    '1,250 kcal',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: .bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    '750 kcal remaining',
                    style: TextStyle(color: Colors.white),
                  ),
                ],
              ),
            ),
            SizedBox(height: 28),

            _buildMealSection('Breakfast', '350 kcal', [
              _buildFoodItem(
                'Boiled Eggs',
                '2 pieces',
                '140 kcal',
                Icons.egg_alt,
              ),

              _buildFoodItem(
                'Whole Wheat Bread',
                '2 slices',
                '210 kcal',
                Icons.bakery_dining,
              ),
            ]),
            SizedBox(height: 24),
            _buildMealSection('Lunch', '600 kcal', [
              _buildFoodItem(
                'White Rice',
                '1 plate',
                '300 kcal',
                Icons.rice_bowl,
              ),
              _buildFoodItem(
                'Chicken Curry',
                '1 serving',
                '300 kcal',
                Icons.lunch_dining,
              ),
            ]),
            SizedBox(height: 24),

            _buildMealSection('Dinner', 'No meals yet', []),
            SizedBox(height: 24),

            _buildMealSection('Snacks', '300 kcal', [
              _buildFoodItem('Apple', '1 medium', '95 kcal', Icons.apple),
              _buildFoodItem(
                'Almonds',
                '30 grams',
                '205 kcal',
                Icons.energy_savings_leaf,
              ),
            ]),
            SizedBox(height: 24),

            // Add food button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AddFoodScreen(),
                      ));
                },
                icon: Icon(Icons.add),
                label: Text('Add Food'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF16A36A),
                  foregroundColor: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
  // Create a meal section.
Widget _buildMealSection(
    String title,
    String calories,
    List<Widget> foods,
    ){
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 19,
                fontWeight: .bold,
              ),
            ),
            Text(
              calories,
              style: TextStyle(
                color: Color(0xFF16A36A),
                fontWeight: .bold,
              ),
            ),
          ],
        ),
        SizedBox(height: 12,),
        ...foods,
      ],
    );
}
// Create an individual food Item.
Widget _buildFoodItem(
    String name,
    String quantity,
    String calories,
    IconData icon,
    ){
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Color(0xFFE8F5EE),
          child: Icon(
            icon, color: Color(0xFF16A36A),
          ),
        ),
        title: Text(
          name,
          style: TextStyle(fontWeight: .w600),
        ),
        subtitle: Text(quantity),
        trailing: Text(
          calories,
          style: TextStyle(fontWeight: .bold),
        ),
      ),
    );
}
}


















