class Utente {
   final int? idUtente;
   final String nome;
   final String cognome;
   final String dataNascita;

   Utente({
     this.idUtente,
     required this.nome,
     required this.cognome,
     required this.dataNascita
   });



  factory Utente.fromJson(Map<String, dynamic> json) {
     return Utente(
       idUtente: json["idUtente"] as int,
       nome: json["nome"] as String,
       cognome: json["cognome"] as String,
       dataNascita: json["dataNascita"] as String,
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