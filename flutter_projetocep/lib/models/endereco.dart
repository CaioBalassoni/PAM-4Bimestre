class Endereco {

  final String cep;
  final String logradouro;
  final String complemento;
  final String bairro;
  final String localidade;
  final String uf;
  final String estado;
  final String regiao;

  Endereco({
    required this.cep,
    required this.logradouro,
    required this.complemento,
    required this.bairro,
    required this.localidade,
    required this.uf,
    required this.estado,
    required this.regiao,
  });

  factory Endereco.fromJson(Map<String, dynamic> json){
    return Endereco(
      cep: json["CEP"] ?? "",
      logradouro: json["Logradouro"] ?? "",
      complemento: json["Complemento"] ?? "",
      bairro: json["Bairro"] ?? "",
      localidade: json["Localidade"] ?? "",
      uf: json["UF"] ?? "",
      estado: json["Estado"] ?? "",
      regiao: json["Região"] ?? "",
    );
  }
}