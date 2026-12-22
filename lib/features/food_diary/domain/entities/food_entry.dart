

class FoodEntry {
  final String? id;
  final String foodName;
  final String quantity;
  final String mealType;
  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final DateTime loggedAt;

  const FoodEntry({
    this.id,
    required this.foodName,
    required this.quantity,
    required this.mealType,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.loggedAt,
  });
}
