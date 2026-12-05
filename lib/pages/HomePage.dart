import 'package:flutter/cupertino.dart';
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

  List<TipoSpesa> _tipoSpesaList = [];

  @override
  void initState() {
    super.initState();

    initTipoSpesa();
  }

  void initTipoSpesa() async {
    List<TipoSpesa> dati = await tipoSpesaService.getAll();

    setState(() {
      _tipoSpesaList = dati;
    });
  }

  @override
  Widget build(BuildContext context) {
    if(_tipoSpesaList.isEmpty){
      return Text("Caricamento...");
    }

    return Text("Caricamento Riuscito");
  }

}