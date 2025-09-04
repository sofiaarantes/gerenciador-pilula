import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  final String apiUrl = "https://seu-endpoint-api.com/conteudos";

  Future<List<dynamic>> fetchConteudos() async {
    final response = await http.get(Uri.parse(apiUrl));
    if (response.statusCode == 200) {
      return json.decode(response.body); // Retorna uma lista de conteúdos
    } else {
      throw Exception('Erro ao carregar conteúdos');
    }
  }
}
