class TipoSpesa {

  final int idTipoSpesa;
  final String nome;

  TipoSpesa({
    required this.idTipoSpesa,
    required this.nome
  });


  factory TipoSpesa.fromJson(Map<String, dynamic> json) {
    return TipoSpesa(
      idTipoSpesa: json['idTipoSpesa'] as int,
      nome: json['nome'] as String,
    );
  }

  //Metodo per convertire l'oggetto in Map
  Map<String, dynamic> toJson() {
    return {
      'idTipoSpesa': idTipoSpesa,
      'nome': nome,
    };
  }
}