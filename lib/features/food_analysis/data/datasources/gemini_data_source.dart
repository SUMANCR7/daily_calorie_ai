
import 'dart:io';

import 'package:firebase_ai/firebase_ai.dart';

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
  Future<String> analyzeFoodImage(File image) async {
    final imageBytes = await image.readAsBytes();


    final prompt = '''
You are a professional food nutrition estimation assistant
for a calorie tracking application.

Analyze the food image carefully.

TASK:
1. Identify the visible food.
2. Estimate the edible portion size.
3. Estimate calories and macronutrients.

CONSISTENCY RULES:
- Use the visible portion as the basis for estimation.
- Assume a standard serving when exact portion size is unclear.
- Use realistic average nutritional values.
- Do not unnecessarily increase or decrease estimates.
- Do not invent ingredients that are not reasonably visible.
- Consider visible oil, sauces and toppings.
- Keep estimates consistent for the same food and portion.

OUTPUT RULES:
- Return ONLY valid JSON.
- Do not use Markdown.
- All nutrition values must be numbers.
- Calories must be in kcal.
- Protein, carbs and fat must be in grams.
- Round calories to whole numbers.
- Round macronutrients to one decimal place.

Return this exact JSON structure:

{
  "foodName": "Food name",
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

    return result;
  }
}
