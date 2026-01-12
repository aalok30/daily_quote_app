import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quote.dart';

class ApiService {
  static const String _baseUrl = 'https://dummyjson.com';

  Future<Quote> fetchRandomQuote() async {
    try {
      final response = await http.get(Uri.parse('$_baseUrl/quotes/random'));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Quote.fromJson(data);
      } else {
        throw Exception('Failed to load quote (Status: ${response.statusCode})');
      }
    } catch (e) {
      throw Exception('Failed to connect to the server: $e');
    }
  }
}
