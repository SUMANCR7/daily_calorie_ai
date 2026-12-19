import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class AnalyticsScreen extends StatelessWidget {
  const AnalyticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Analytics', style: TextStyle(fontWeight: .bold)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Your Progress 📊',
              style: TextStyle(fontSize: 24, fontWeight: .bold),
            ),
            SizedBox(height: 6),
            Text(
              'Track your nutrition journey.',
              style: TextStyle(color: Colors.grey.shade600),
            ),
            SizedBox(height: 24),

            // Average calorie card
            _buildSummaryCard(),

            SizedBox(height: 28),
            Text(
              'Weekly Calorie Intake',
              style: TextStyle(fontSize: 20, fontWeight: .bold),
            ),
            SizedBox(height: 16),

            // Weekly chart
            Container(
              height: 250,
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: BarChart(
                BarChartData(
                  maxY: 2500,
                  minY: 0,
                  gridData: FlGridData(show: true, drawVerticalLine: false),
                  borderData: FlBorderData(show: false),

                  titlesData: FlTitlesData(
                    topTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(showTitles: false),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 38,
                        interval: 500,
                        getTitlesWidget: (value, meta) {
                          return Text(
                            value.toInt().toString(),
                            style: TextStyle(fontSize: 10),
                          );
                        },
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) {
                          const days = [
                            'Mon',
                            'Tue',
                            'Wed',
                            'Thu',
                            'Fri',
                            'Sat',
                            'Sun',
                          ];
                          if (value.toInt() < 0 ||
                              value.toInt() >= days.length) {
                            return SizedBox();
                          }
                          return Padding(
                            padding: EdgeInsets.only(top: 8),
                            child: Text(
                              days[value.toInt()],
                              style: TextStyle(fontSize: 11),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  barGroups: [
                    _buildBar(0, 1800),
                    _buildBar(1, 2100),
                    _buildBar(2, 1600),
                    _buildBar(3, 2200),
                    _buildBar(4, 1900),
                    _buildBar(5, 1500),
                    _buildBar(6, 2000),
                  ],
                ),
              ),
            ),
            SizedBox(height: 28),

            Text(
              'Macronutrient Breakdown',
              style: TextStyle(fontSize: 20, fontWeight: .bold),
            ),
            SizedBox(height: 16),

            _buildNutritionCard('Protein', '65g', 0.65, Colors.blue),

            _buildNutritionCard('Carbs', '120g', 0.60, Colors.orange),

            _buildNutritionCard('Fat', '40g', 0.50, Colors.purple),

            SizedBox(height: 28),

            _buildWeeklySummary(),

            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // Creates one bar in the weekly chart.
  BarChartGroupData _buildBar(int x, double calories) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: calories,
          color: Color(0xFF16A36A),
          width: 16,
          borderRadius: BorderRadius.circular(5),
        ),
      ],
    );
  }

  // Creates average calorie summary
  Widget _buildSummaryCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFF16A36A),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Average Daily Calories', style: TextStyle(color: Colors.white)),
          SizedBox(height: 10),
          Text(
            '1, 871 kcal',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: .bold,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Your weekly nutrition overview',
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }

  // Creats nutrition progress card
  Widget _buildNutritionCard(
    String title,
    String amount,
    double progress,
    Color color,
  ) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title, style: TextStyle(fontWeight: .bold)),
                Text(
                  amount,
                  style: TextStyle(fontWeight: .bold, color: color),
                ),
              ],
            ),
            SizedBox(height: 12),

            LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: Colors.grey.shade200,
              valueColor: AlwaysStoppedAnimation<Color>(color),
              borderRadius: BorderRadius.circular(10),
            ),
          ],
        ),
      ),
    );
  }

  // Creates Weekly summary
  Widget _buildWeeklySummary() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFFE8F5EE),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Weekly Summary', style: TextStyle(fontWeight: .bold)),
          SizedBox(height: 12),
          Text('Average calories: 1,871 kcal/day'),
          SizedBox(height: 8),
          Text('Total calories: 13,100 kcal'),
          SizedBox(height: 8),
          Text('Tracked days: 7 days'),
        ],
      ),
    );
  }
}
