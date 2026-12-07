import 'dart:convert';

import 'package:gestione_spese_client/models/utente.dart';
import 'package:http/http.dart' as http;

class UtenteService {
  static const String baseUrl = 'http://localhost:5000/gestione_spese_server/utente';

  Future<Utente> getById(int id) async {
    final response = await http.get(Uri.parse("$baseUrl/getById/$id"));

    if(response.statusCode == 200) {
      final dynamic jsonResponse = jsonDecode(response.body);

      Utente utenteResponse = Utente.fromJson(
          jsonResponse as Map<String, dynamic>
      );

      print("[Utente_Service]: getById is OK!");

      return utenteResponse;
    } else{
      throw Exception('Errore di comunicazione col server: ${response.statusCode}');
    }
  }

  Future<Utente> create(String nome, String cognome, DateTime dataNascita) async {

    var body = { "nome" : nome, "cognome" : cognome, "dataNascita" : dataNascita };

    final response = await http.post(Uri.parse("$baseUrl/create"), body : body);

    if(response.statusCode == 200) {
      final dynamic jsonResponse = jsonDecode(response.body);

      Utente utenteResponse = Utente.fromJson(
        jsonResponse as Map<String, dynamic>
      );

      print("[Utente_Service]: create is OK!");

      return utenteResponse;
    } else {
      throw Exception('Errore di comunicazione col server: ${response.statusCode}');
    }
  }

  Future<Utente> update(String nome, String cognome, DateTime dataNascita, int id) async {
    var body = { "nome" : nome, "cognome" : cognome, "dataNascita" : dataNascita };
    
    final response = await http.put(Uri.parse("$baseUrl/create/$id"), body: body);

    if(response.statusCode == 200) {
      final jsonResponse = jsonDecode(response.body);

      Utente utenteResponse = Utente.fromJson(
        jsonResponse as Map<String, dynamic>
      );

      print("[Utente_Service]: update is ok");

      return utenteResponse;
    } else {
      throw Exception('Errore di comunicazione col server: ${response.statusCode}');
    }
  }

  Future<bool> delete(int id) async {
    final response = await http.delete(Uri.parse("$baseUrl/delete/$id"));

    if(response.statusCode == 200) {
      print("[Utente_Service]: delete is ok");

      return true;
    } else {
      throw Exception('Errore di comunicazione col server: ${response.statusCode}');
    }
  }
}