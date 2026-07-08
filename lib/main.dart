import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: true,
      builder: (context) => const MeuApp(),
    ),
  );
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      useInheritedMediaQuery: true,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          secondary: const Color.fromARGB(255, 80, 6, 199),
        ),
      ),
      home: const TeladDesign(),
    );
  }
}

class TeladDesign extends StatelessWidget {
  const TeladDesign({super.key});

  @override
  Widget build(BuildContext context) {
    final cores = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'A Barraca do Beijo',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 45, 6, 70),
            letterSpacing: 10,
          ),
        ),
        backgroundColor: cores.secondary,
        centerTitle: true,
      ),
      body: Column(
        children: [
          const TextosPergunta(
            'O filme A Barraca do Beijo acompanha Elle e Lee, melhores amigos que criaram regras de amizade, incluindo a proibição de se envolverem com parentes um do outro. A trama se complica quando Elle decide organizar a barraca do beijo e acaba beijando Noah, o irmão mais velho e popular de Lee. ',
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Image.network(
              'https://www.adorocinema.com/filmes/filme-252178/',
              height: 650,
              width: 550,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 50),
        ],
      ),
    );
  }
}

class BotaoResposta extends StatelessWidget {
  final String texto;

  const BotaoResposta(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
    );
  }
}

class TextosPergunta extends StatelessWidget {
  final String texto;

  const TextosPergunta(this.texto, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.all(20),
      child: Text(
        texto,
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}