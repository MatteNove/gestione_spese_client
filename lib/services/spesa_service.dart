import 'dart:convert';

import '../models/spesa.dart';
import 'package:http/http.dart' as http;

class SpesaService {
  final String baseUrl = 'http://localhost:5000/gestione_spese_server/spesa';

  Future<List<Spesa>> getAll() async {
    final response = await http.get(Uri.parse("$baseUrl/getAll"));

    if(response.statusCode == 200) {
      final List<dynamic> jsonResponse = jsonDecode(response.body);

      List<Spesa> listaSpesaResponse = jsonResponse.map((item) => Spesa.fromJson(item as Map<String, dynamic>)).toList();

      print("[Spesa_Service]: getAll is OK!");

      return listaSpesaResponse;
    } else {
      throw Exception("Errore di comunicazione col server: ${response.statusCode}");
    }
  }

  Future<Spesa> getById(int id) async {
    final response = await http.get(Uri.parse("$baseUrl/getById/$id"));

    if(response.statusCode == 200) {
      final dynamic jsonResponse = jsonDecode(response.body);

      final Spesa spesaResponse = Spesa.fromJson(jsonResponse);

      print("[Spesa_Service]: getById is OK!");

      return spesaResponse;
    } else {
      throw Exception("Errore di comunicazione col server: ${response.statusCode}");
    }
  }
}