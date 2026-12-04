import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/endereco.dart';

class CepService{


  Future<List<Endereco>> buscarEnderecos(String cep) async{

    final urlBusca = 
      'https://viacep.com.br/ws/$cep/json/';

    final responseBusca = 
      await http.get(Uri.parse(urlBusca));

    print(responseBusca);

    final dadosBusca = 
      json.decode(responseBusca.body);

    print(dadosBusca);

    if (dadosBusca['Search'] != null){

      print('CEP não encontrado');


      }
      return dadosBusca;
    }

  }
