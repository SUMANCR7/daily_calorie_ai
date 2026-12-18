import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('DailyCal AI', style: TextStyle(fontWeight: .bold)),
       centerTitle: true,
        actions: [Icon(Icons.notifications_none), SizedBox(width: 16)],
      ),
      body: SingleChildScrollView(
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
                    '1,250/ 2,000',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: .bold,
                    ),
                  ),
                  SizedBox(height: 16),
                  LinearProgressIndicator(
                    value: 1250 / 2000,
                    minHeight: 10,
                    backgroundColor: Colors.white24,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  SizedBox(height: 10),
                  Text(
                    '750 kcal remaining',
                    style: TextStyle(color: Colors.white),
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
                _buildMacroCard('Protein', '65g', Colors.blue),
                SizedBox(width: 10),
                _buildMacroCard('Carbs', '120g', Colors.orange),
                SizedBox(width: 10),
                _buildMacroCard('Fat', '40g', Colors.purple),
              ],
            ),
            SizedBox(height: 28),

            // Food scanning button
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                onPressed: () {},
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
            SizedBox(height: 28),

            Text(
              'Recent Meals',
              style: TextStyle(fontSize: 20, fontWeight: .bold),
            ),
            SizedBox(height: 16),

            ListTile(
              leading: CircleAvatar(child: Icon(Icons.breakfast_dining)),
              title: Text('Breakfast'),
              subtitle: Text('Eggs and Bread'),
              trailing: Text('350 kcal'),
            ),

            ListTile(
              leading: CircleAvatar(child: Icon(Icons.lunch_dining)),
              title: Text('Lunch'),
              subtitle: Text('Rice and Chicken'),
              trailing: Text('600 kcal'),
            ),
          ],
        ),
      ),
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
