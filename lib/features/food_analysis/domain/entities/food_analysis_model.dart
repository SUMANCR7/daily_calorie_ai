
class FoodAnalysisModel {
  final String foodName;
  final double estimatedGrams;
  final double calories;
  final double protein;
  final double carbs;
  final double fat;

  const FoodAnalysisModel({
    required this.foodName,
    required this.estimatedGrams,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
  });

  factory FoodAnalysisModel.fromJson(Map<String, dynamic> json) {
    return FoodAnalysisModel(
      foodName: json['foodName'] as String,
      estimatedGrams: (json['estimatedGrams'] as num).toDouble(),
      calories: (json['calories'] as num).toDouble(),
      protein: (json['protein'] as num).toDouble(),
      carbs: (json['carbs'] as num).toDouble(),
      fat: (json['fat'] as num).toDouble(),
    );
  }
}
