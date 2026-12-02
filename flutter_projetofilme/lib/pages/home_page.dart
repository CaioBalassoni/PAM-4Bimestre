import 'package:flutter/material.dart';
import 'package:flutter_projetofilme/services/omdb_service.dart';

class HomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController controller = 
    TextEditingController();

  final OmdbService service = OmdbService();

  List<Filme> filmes = [];

  bool carregando = false;

  Future<void> pesquisar() async{

    setState(() {
      carregando = true;
    });

    filmes = 
      await service.buscarFilmes(
        controller.text,
      );
  }

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}