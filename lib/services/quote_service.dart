import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;

class QuoteService {
  static final List<Map<String, String>> _fallbackQuotes = [
    {
      'content': 'The only way to do great work is to love what you do.',
      'author': 'Steve Jobs',
    },
    {
      'content': 'Start where you are. Use what you have. Do what you can.',
      'author': 'Arthur Ashe',
    },
    {
      'content':
          'Success is not final, failure is not fatal: it is the courage to continue that counts.',
      'author': 'Winston Churchill',
    },
    {
      'content': 'Small steps every day add up to big results.',
      'author': 'Unknown',
    },
  ];

  final Random _random = Random();

  Future<Map<String, dynamic>> fetchQuote() async {
    try {
      final response = await http
          .get(Uri.parse('https://api.quotable.io/random'))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data is Map<String, dynamic> &&
            data.containsKey('content') &&
            data.containsKey('author')) {
          return {
            'content': data['content'].toString(),
            'author': data['author'].toString(),
          };
        }
      }
    } catch (_) {
      // Ignore network/API errors and fall back to a local quote.
    }

    return _fallbackQuotes[_random.nextInt(_fallbackQuotes.length)];
  }
}
