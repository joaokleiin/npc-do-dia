import 'dart:convert';
import 'package:http/http.dart' as http;

class OracleService {
  static Future<String> getAdvice() async {
    try {
      final response = await http.get(
        Uri.parse('https://api.adviceslip.com/advice'),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data['slip']['advice'];
      }
      return 'O oráculo está em silêncio hoje.';
    } catch (e) {
      return 'O oráculo está em silêncio hoje.';
    }
  }
}