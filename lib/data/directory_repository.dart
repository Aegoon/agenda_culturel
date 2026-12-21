import 'dart:convert';
import 'package:http/http.dart' as http;
import '../domain/artiste.dart';
import '../domain/lieu.dart';
import 'artiste_model.dart';
import 'lieu_model.dart';

class DirectoryRepository {
  static const String _baseUrl =
      'https://raw.githubusercontent.com/Aegoon/agenda_culturel/main/data';

  Future<List<dynamic>> _fetchJsonList(String file) async {
    final response = await http.get(Uri.parse('$_baseUrl/$file'));
    if (response.statusCode != 200) {
      throw Exception('Erreur de chargement : ${response.statusCode}');
    }
    return jsonDecode(utf8.decode(response.bodyBytes)) as List<dynamic>;
  }

  Future<List<Lieu>> fetchLieux() async {
    final data = await _fetchJsonList('lieux.json');
    return data
        .map((e) => LieuModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<List<Artiste>> fetchArtistes() async {
    final data = await _fetchJsonList('artistes.json');
    return data
        .map((e) => ArtisteModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}