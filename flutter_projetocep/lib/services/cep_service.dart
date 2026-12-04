import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/endereco.dart';

class CepService{


  Future<List<Endereco>> buscarEnderecos(String cep) async{
    
    List<Endereco> listaEnderecos = [];

    final urlBusca = 
      'https://viacep.com.br/ws/$cep/json/';

    final responseBusca = 
      await http.get(Uri.parse(urlBusca));

    final dadosBusca = 
      json.decode(responseBusca.body);

    if (dadosBusca['Search'] != null){

      print('CEP não encontrado');


      }
      return dadosBusca['Search']
        .map<Endereco>((json) => Endereco.fromJson(json))
        .toList();
    }

  }
