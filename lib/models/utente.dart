class Utente {
   final int? id;
   final String nome;
   final String cognome;
   final DateTime dataNascita;

   Utente({
     this.id,
     required this.nome,
     required this.cognome,
     required this.dataNascita
   });



  factory Utente.fromJson(Map<String, dynamic> json) {
     return Utente(
       id: json["id"] as int,
       nome: json["nome"] as String,
       cognome: json["cognome"] as String,
       dataNascita: json["dataNascita"] as DateTime,
     );
  }

  Map<String, dynamic> toJson() {
     return{
       'nome': nome,
       'cognome': cognome,
       'dataNascita' : dataNascita
     };
   }
}