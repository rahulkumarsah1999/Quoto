import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:task_manager/models/quote_model.dart';

class QuoteApi {
  static const String _baseUrl = 'https://zenquotes.io/api/random';

   Future<QuoteModel>
  fetchMotivational() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl?tags=motivational'),
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return QuoteModel.fromJson(data[0]);
      } else {
        throw Exception('Failed to fetch quote',);
      }
    } catch (e) {
      throw Exception(
        'Error: $e',
      );
    }
  }
}