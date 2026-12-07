import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gestione_spese_client/Tables/tipo_spesa_table.dart';
import 'package:gestione_spese_client/models/tipo_spesa.dart';
import 'package:gestione_spese_client/models/utente.dart';
import 'package:gestione_spese_client/services/tipo_spesa_service.dart';
import 'package:gestione_spese_client/services/utente_service.dart';

class Homepage extends StatefulWidget{
  const Homepage({
    super.key,
  });

  @override
  State<Homepage> createState() => HomePageState();

}

class HomePageState extends State<Homepage> {

  final TipoSpesaService tipoSpesaService = TipoSpesaService();
  final UtenteService utenteService = UtenteService();

  List<TipoSpesa> tipoSpesaList = [];
  Utente? utente;

  int id = 5;

  @override
  void initState() {
    super.initState();

    initTipoSpesa();
    initUtente();
  }

  void initTipoSpesa() async {
    List<TipoSpesa> dati = await tipoSpesaService.getAll();

    setState(() {
      tipoSpesaList = dati;
    });
  }

  void initUtente() async {
    Utente user = await utenteService.getById(id);

    setState(() {
      utente = user;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          utenteSelezionato(),
          body(),
        ],
      ),
    );
  }

  Widget utenteSelezionato() {
    if(utente == null) {
      return Text("Utente non selezionato");
    } else {
      return Text("Utente Selezionato: ${utente?.cognome} " " ${utente?.cognome}");
    }
  }

  Widget body() {
    return TipoSpesaTable(listaTipoSpesa: tipoSpesaList);
  }

}