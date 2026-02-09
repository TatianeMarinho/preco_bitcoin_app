import 'package:go_router/go_router.dart';
import 'package:preco_bitcoin_app/home.dart';

final GoRouter router = GoRouter(
  //definindo as rotas do aplicativo
  routes: [
    //lista de rotas
    GoRoute(
      path: '/', //se o caminho for esse
      builder: (context, state) => const Home(), // construa essa tela
    ),
  ],
);
