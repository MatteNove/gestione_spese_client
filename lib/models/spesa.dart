class Spesa {

  int idSpesa;
  double importo;
  String descrizione;
  String dataSpesa;
  int idUtente;
  int idTipoSpesa;

  Spesa({
    required this.idSpesa,
    required this.importo,
    required this.descrizione,
    required this.dataSpesa,
    required this.idUtente,
    required this.idTipoSpesa,
  });

  factory Spesa.fromJson(Map<String, dynamic> json) {
    return Spesa(
        idSpesa: json["idSpesa"],
        importo: json["importo"],
        descrizione: json["descrizione"],
        dataSpesa: json["dataSpesa"],
        idUtente: json["idUtente"],
        idTipoSpesa: json["idTipoSpesa"]
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "idSpesa" : idSpesa,
      "importo" : importo,
      "descrizione" : descrizione,
      "dataSpesa" : dataSpesa,
      "idUtente" : idUtente,
      "idTipoSpesa" : idTipoSpesa
    };
  }
}