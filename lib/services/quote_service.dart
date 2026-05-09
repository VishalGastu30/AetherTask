import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import '../models/quote_model.dart';

class QuoteService {
  static const String _primaryUrl = 'https://zenquotes.io/api/random';

  static const List<Map<String, String>> _fallbackQuotes = [
    {'content': 'Focus on what matters, and let the rest fall into place.', 'author': 'AetherTask'},
    {'content': 'Clarity is not given. It is crafted.', 'author': 'AetherTask'},
    {'content': 'Every task completed is a testament to your discipline.', 'author': 'AetherTask'},
  ];

  Future<Quote> fetchQuote() async {
    try {
      final response = await http.get(Uri.parse(_primaryUrl)).timeout(const Duration(seconds: 5));
      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body);
        if (data.isNotEmpty) {
          return Quote.fromZenQuotes(data[0]);
        }
      }
      throw Exception('Failed to load quote');
    } catch (e) {
      final fallback = _fallbackQuotes[Random().nextInt(_fallbackQuotes.length)];
      return Quote(content: fallback['content']!, author: fallback['author']!);
    }
  }
}
