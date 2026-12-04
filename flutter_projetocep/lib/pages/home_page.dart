import 'package:flutter/material.dart';
import '../services/cep_service.dart';
import '../models/endereco.dart';


class HomePage extends StatefulWidget {
  const new({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
final TextEditingController controller = 
      TextEditingController();

    final CepService service = CepService();

    Endereco endereco = Endereco(
      cep: '',
      logradouro: '',
      complemento: '',
      bairro: '',
      localidade: '',
      uf: '',
      estado: '',
      regiao: '',
    );

    bool carregando = false;

    Future<void> pesquisar() async{

      setState(() {
        carregando = true;
      });

      endereco = await service.buscarEnderecos(controller.text);

      setState(() {
        carregando = false;
      });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Buscar Endereços'),
      ), // AppBar
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: 'Digite o CEP: ',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ), // OutlineInputBorder
                suffixIcon: IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: pesquisar,
                ), // IconButton
              ), // InputDecoration
            ),
            const SizedBox(height: 15),
            if (carregando)
              const CircularProgressIndicator(),
            Expanded(
              child: ListView.builder(
                itemCount: 1,
                itemBuilder: (context, index) {
                  // final endereco = enderecos[index];
                  return Card(
                    elevation: 4,
                    margin:
                        const EdgeInsets.only(
                      bottom: 12,
                    ), // EdgeInsets.only
                    child: Padding(
                      padding:
                          const EdgeInsets.all(10),
                      child: Row(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,
                              children: [
                                Text(
                                  endereco.cep,
                                  style:
                                      const TextStyle(
                                    fontSize: 18,
                                    fontWeight:
                                        FontWeight.bold,
                                  ), // TextStyle
                                ), // Text
                                const SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  'Logradouro: ${endereco.logradouro}',
                                ), // Text
                                const SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  'Complemento: ${endereco.complemento}',
                                  maxLines: 5,
                                  overflow:
                                      TextOverflow
                                          .ellipsis,
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  'Bairro: ${endereco.bairro}',
                                  maxLines: 5,
                                  overflow:
                                      TextOverflow
                                          .ellipsis,
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  'Cidade: ${endereco.localidade}',
                                  maxLines: 5,
                                  overflow:
                                      TextOverflow
                                          .ellipsis,
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  'UF: ${endereco.uf}',
                                  maxLines: 5,
                                  overflow:
                                      TextOverflow
                                          .ellipsis,
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                Text(
                                  'Estado: ${endereco.estado}',
                                  maxLines: 5,
                                  overflow:
                                      TextOverflow
                                          .ellipsis,
                                ),
                                Text(
                                  'Região: ${endereco.regiao}',
                                  maxLines: 5,
                                  overflow:
                                      TextOverflow
                                          .ellipsis,
                                ),
                              ],
                            ), // Column
                          ), // Expanded
                        ],
                      ), // Row
                    ),
                  ); // Card
                },
              ), // ListView.builder
            ),
          ],
        ), // Column
      ), // Padding
    ); // Scaffold
  }
}

