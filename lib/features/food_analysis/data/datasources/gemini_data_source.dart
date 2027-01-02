
import 'dart:convert';
import 'dart:io';

import 'package:firebase_ai/firebase_ai.dart';

import '../../domain/entities/food_analysis_model.dart';

class GeminiDataSource {
  final GenerativeModel _model;

  GeminiDataSource()
      : _model = FirebaseAI.googleAI().generativeModel(
    model: 'gemini-4-hydrogen',
  );

  // Test Gemini connection
  Future<String> generateTestResponse() async {
    final prompt = [
      Content.text(
        'Hello Gemini! Please introduce yourself in one short sentence.',
      ),
    ];

    final response = await _model.generateContent(prompt);

    final result = response.text;

    if (result == null || result.isEmpty) {
      throw Exception('Gemini returned an empty response.');
    }

    return result;
  }

  // Analyze food image
  Future<FoodAnalysisModel> analyzeFoodImage(File image) async {
    final imageBytes = await image.readAsBytes();


    final prompt = '''
You are a professional food nutrition estimation assistant
for a calorie tracking application.

Analyze the food image carefully.

TASK:
1. Identify the visible food.
2. Estimate the edible portion size in grams.
3. Estimate calories and macronutrients based on the edible portion.

PORTION ESTIMATION RULES:
- Estimate the amount of food actually visible in the image.
- Do not assume that the entire dish or package is being consumed.
- Estimate the edible portion weight in grams.
- If the exact weight is unknown, use a realistic standard serving.
- For whole chicken, estimate edible meat and skin separately from bones.
- Never count bones as edible food.
- Consider whether the skin is present and likely to be eaten.
- For chicken, consider the cooking method, visible oil and skin.
- Do not assume that a whole chicken's total weight is its edible weight.
- Avoid exaggerating the portion size.
- The estimatedGrams value must represent edible food weight only, excluding bones and other inedible parts.

NUTRITION RULES:
- Use realistic average nutritional values.
- Estimate protein mainly from edible meat and other visible protein sources.
- Estimate fat based on visible skin, oil and cooking method.
- Estimate carbohydrates only from visible or reasonably identifiable
  carbohydrate-containing ingredients.
- Do not invent ingredients that are not reasonably visible.
- Consider visible oil, sauces, coatings and toppings.
- Do not unnecessarily increase or decrease estimates.

CALORIE CONSISTENCY:
- Calories should be reasonably consistent with macronutrients.
- Use approximately 4 kcal per gram of protein.
- Use approximately 4 kcal per gram of carbohydrates.
- Use approximately 9 kcal per gram of fat.
- Small differences due to rounding and food composition are acceptable.

OUTPUT RULES:
- Return ONLY valid JSON.
- Do not use Markdown.
- All nutrition values must be numbers.
- estimatedGrams must be a number representing edible food weight in grams.
- Calories must be in kcal.
- Protein, carbs and fat must be in grams.
- Round estimatedGrams to a whole number.
- Round calories to whole numbers.
- Round macronutrients to one decimal place.
- Never return negative values.
- Do not include explanations outside the JSON.

Return this exact JSON structure:

{
  "foodName": "Food name",
  "estimatedGrams": 250,
  "calories": 250,
  "protein": 10.0,
  "carbs": 30.0,
  "fat": 8.0
}
''';


    final content = [
      Content.text(prompt),
      Content.inlineData('image/jpeg', imageBytes),
    ];

    final response = await _model.generateContent(content);

    final result = response.text;

    if (result == null || result.isEmpty) {
      throw Exception('Gemini returned an empty response.');
    }

    try {
      final jsonString = result
          .replaceAll('```json', '')
          .replaceAll('```', '')
          .trim();

      final Map<String, dynamic> jsonData = jsonDecode(jsonString);

      return FoodAnalysisModel.fromJson(jsonData);
    } catch (e) {
      throw Exception('Failed to parse Gemini food analysis: $e');
    }
  }
}
