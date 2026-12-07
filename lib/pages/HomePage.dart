import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gestione_spese_client/Tables/tipo_spesa_table.dart';
import 'package:gestione_spese_client/models/tipo_spesa.dart';
import 'package:gestione_spese_client/services/tipo_spesa_service.dart';

class Homepage extends StatefulWidget{
  const Homepage({
    super.key,
  });

  @override
  State<Homepage> createState() => HomePageState();

}

class HomePageState extends State<Homepage> {

  final TipoSpesaService tipoSpesaService = TipoSpesaService();

  List<TipoSpesa> tipoSpesaList = [];

  @override
  void initState() {
    super.initState();

    initTipoSpesa();
  }

  void initTipoSpesa() async {
    List<TipoSpesa> dati = await tipoSpesaService.getAll();

    setState(() {
      tipoSpesaList = dati;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          title(),
          body(),
        ],
      ),
    );
  }

  Widget title() {
    return Center(
      child: Text("Gestione Spese"),
    );
  }

  Widget body() {
    return TipoSpesaTable(listaTipoSpesa: tipoSpesaList);
  }

}