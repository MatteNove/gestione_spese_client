
import 'package:flutter/material.dart';
import 'package:gestione_spese_client/services/tipo_spesa_service.dart';
import 'pages/HomePage.dart';

void main() {
  runApp(const GestioneSpese());
}

class GestioneSpese extends StatelessWidget {

 const GestioneSpese({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Homepage(
      )
    );
  }
}



