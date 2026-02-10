import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:preco_bitcoin_app/theme/app_colors.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  Map<String, dynamic> _cotacoes = {}; //variável para armazenar as cotações
  bool _carregando = false; //variável para controlar o estado de carregamento

  //função para buscar as cotações do Bitcoin
  Future<void> _buscarCotacao() async {
    //future para indicar que a função é assíncrona
    setState(() {
      _carregando = true; //mostra o loading
    });

    final url = Uri.parse(
      'https://blockchain.info/ticker',
    ); //url da API para buscar as cotações
    final response = await http.get(url); //faz a requisição GET para a API
    final data = json.decode(response.body); //decodifica a resposta JSON

    setState(() {
      _cotacoes = {
        'BRL': data['BRL'],
        'USD': data['USD'],
        'EUR': data['EUR'],
      }; //salvo só os objetos desejados
      _carregando = false; //oculta o loading
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("images/bitcoin.png"),
            const Text(
              'Cotação atual',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.accent,
              ),
            ),

            const SizedBox(height: 30),

            // CARREGAMENTO OU COTAÇÕES
            if (_carregando) //se estiver carregando
              const CircularProgressIndicator(
                color: AppColors.highlight,
              ) //mostra o loading
            else if (_cotacoes
                .isNotEmpty) //se não estiver carregando e tiver cotações
              Column(
                children: _cotacoes.entries.map((entry) {
                  //itera sobre as entradas do mapa
                  final info = entry.value; //salva os valores do objeto interno

                  return Container(
                    margin: const EdgeInsets.symmetric(vertical: 8),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(25),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${info['symbol']}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black38,
                          ),
                        ),
                        Text(
                          '${info['last'].toStringAsFixed(2)}', //formata o valor com duas casas decimais
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),

            //fim do carregamento ou cotações
            const SizedBox(height: 30),

            ElevatedButton(
              //botão para atualizar as cotações
              onPressed: _buscarCotacao,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: Colors.black,
                elevation: 10, // sombra do botão
                shadowColor: Colors.black.withAlpha(
                  40,
                ), //cor da sombra com transparência
                padding: const EdgeInsets.symmetric(
                  horizontal: 40,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              child: const Text(
                "Atualizar",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black54,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
