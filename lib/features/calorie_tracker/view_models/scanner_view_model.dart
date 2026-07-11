import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ScannerViewModel extends ChangeNotifier {
  File? selectedImage;
  bool isLoading = false;
  String? errorMessage;
  String aiReview = "";
  List<Map<String, dynamic>> foodItems = [];
  int totalCalories = 0;

  final String _apiKey = "castai_v1_cb06229df0a0f8281c1ef8816659e9ef84c6ebcc0ca02c3af318c8383dc7b4ab_010ac585";
  final String _modelId = "minimax-m3";
  final String _apiUrl = "https://llm.kimchi.dev/openai/v1/chat/completions";

  void setImage(File image) {
    selectedImage = image;
    foodItems = [];
    totalCalories = 0;
    aiReview = "";
    errorMessage = null;
    notifyListeners();
  }

  void editCalorie(int index, int change) {
    int newCal = foodItems[index]['calories'] + change;
    if (newCal >= 0) {
      foodItems[index]['calories'] = newCal;
      totalCalories += change;
      notifyListeners();
    }
  }

  void addSideDish(String name, int calories) {
    foodItems.add({"name": name, "calories": calories});
    totalCalories += calories;
    notifyListeners();
  }

  Future<void> analyzeFood() async {
    if (selectedImage == null) return;

    isLoading = true;
    errorMessage = null;
    aiReview = "";
    notifyListeners();

    try {
      List<int> imageBytes = await selectedImage!.readAsBytes();
      String base64Image = base64Encode(imageBytes);

      String prompt = """
        Act as a world-class certified dietitian. Analyze the food image.
        Return ONLY a raw JSON object.
        JSON Format:
        {
          "items": [
            {"name": "Ingredient Name (est. weight)", "calories": 190}
          ],
          "total_calories": 190,
          "reviewer_note": "A professional nutrition advice..."
        }
      """;

      final Map<String, dynamic> body = {
        "model": _modelId,
        "messages": [
          {
            "role": "user",
            "content": [
              {"type": "text", "text": prompt},
              {
                "type": "image_url",
                "image_url": {"url": "data:image/jpeg;base64,$base64Image"}
              }
            ]
          }
        ]
      };

      final response = await http.post(
        Uri.parse(_apiUrl),
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $_apiKey",
        },
        body: jsonEncode(body),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final String aiContent = data['choices'][0]['message']['content'];
        final Map<String, dynamic> parsedData = jsonDecode(aiContent);

        foodItems = List<Map<String, dynamic>>.from(parsedData['items']);
        totalCalories = parsedData['total_calories'];
        aiReview = parsedData['reviewer_note'] ?? "No review provided.";
        isLoading = false;
        notifyListeners();
      } else {
        throw Exception("API Error");
      }
    } catch (e) {
      errorMessage = "The AI couldn't identify this food accurately. Please try again.";
      isLoading = false;
      notifyListeners();
    }
  }
}
