import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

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
      body: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("images/bitcoin.png"),

            const SizedBox(height: 30),

            // CARREGAMENTO OU COTAÇÕES
            if (_carregando) //se estiver carregando
              const CircularProgressIndicator() //mostra o loading
            else if (_cotacoes
                .isNotEmpty) //se não estiver carregando e tiver cotações
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: _cotacoes.entries.map((entry) {
                  //itera sobre as entradas do mapa
                  final info = entry.value; //salva os valores do objeto interno

                  return Column(
                    children: [
                      Text(
                        '${info['symbol']}  ${info['last'].toStringAsFixed(2)}', //formata o valor com duas casas decimais
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  );
                }).toList(),
              ),

            //fim do carregamento ou cotações
            const SizedBox(height: 30),

            ElevatedButton(
              //botão para atualizar as cotações
              onPressed: _buscarCotacao,
              child: const Text("Atualizar"),
            ),
          ],
        ),
      ),
    );
  }
}
