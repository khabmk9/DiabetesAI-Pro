import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  // Use 10.0.2.2 for Android Emulator
  // Use your laptop's IP (e.g., 192.168.1.5) for real device
  static const String baseUrl = 'http://10.0.2.2:8000';

  static Future<Map<String, dynamic>> getPrediction({
    required int pregnancies,
    required double glucose,
    required double bloodPressure,
    required double skinThickness,
    required double insulin,
    required double bmi,
    required double pedigree,
    required int age,
  }) async {
    final url = Uri.parse('$baseUrl/predict');

    try {
      final response = await http.post(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "pregnancies": pregnancies,
          "glucose": glucose,
          "blood_pressure": bloodPressure,
          "skin_thickness": skinThickness,
          "insulin": insulin,
          "bmi": bmi,
          "pedigree": pedigree,
          "age": age
        }),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception("Server Error: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Connection Failed: $e");
    }
  }
}
