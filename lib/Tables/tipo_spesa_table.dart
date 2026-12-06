import 'package:flutter/material.dart';
import 'package:gestione_spese_client/models/tipo_spesa.dart';

class TipoSpesaTable extends StatefulWidget {

  TipoSpesaTable({
    required this.listaTipoSpesa,
  });

  final List<TipoSpesa> listaTipoSpesa;

  @override
  State<TipoSpesaTable> createState() => _tipoSpesaTableState();
}

class _tipoSpesaTableState extends State<TipoSpesaTable> {

  List<DataColumn> _createColums() {
    return [
      DataColumn(
          label: Text("ID")
      ),
      DataColumn(
          label: Text("NOME")
      ),
    ];
  }

  List<DataRow> _createRows() {
    return widget.listaTipoSpesa.map((item) {
      return DataRow(cells: [
        DataCell(
            Text(item.idTipoSpesa.toString())
        ),
        DataCell(
            Text(item.nome)
        )
      ]);
    }
    ).toList();
  }


  @override
  Widget build(BuildContext context) {
    return _buildTable();
  }

  Widget _buildTable() {
    return SafeArea(
            child: DataTable(
              columns: _createColums(),
              rows: _createRows(),
            )
    );
  }
}