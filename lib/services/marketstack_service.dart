import 'dart:convert';
import 'package:http/http.dart' as http;

class MarketstackService {
  final String accessKey = 'SUA_ACCESS_KEY_AQUI';

  /// Busca cotação end-of-day para um ou mais símbolos
  Future<Map<String, dynamic>?> getEodQuote(String symbol) async {
    try {
      final uri = Uri.parse(
          'https://api.marketstack.com/v1/eod?access_key=$accessKey&symbols=$symbol');
      final resp = await http.get(uri);

      if (resp.statusCode == 200) {
        final Map<String, dynamic> data = jsonDecode(resp.body);
        return data;
      } else {
        print('Marketstack error ${resp.statusCode}: ${resp.body}');
        return null;
      }
    } catch (e) {
      print('Erro ao chamar Marketstack: $e');
      return null;
    }
  }
}
