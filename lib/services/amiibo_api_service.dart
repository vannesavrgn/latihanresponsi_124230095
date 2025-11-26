import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/amiibo_model.dart';

class AmiiboApiService {
  static const String baseUrl = 'https://www.amiiboapi.com/api';

  Future<List<Amiibo>> getAllAmiibo() async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/amiibo'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> amiiboList = data['amiibo'];
        return amiiboList.map((json) => Amiibo.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load amiibo data');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<List<Amiibo>> getAmiiboByHead(String head) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl/amiibo/?head=$head'));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List<dynamic> amiiboList = data['amiibo'];
        return amiiboList.map((json) => Amiibo.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load amiibo data by head');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}
