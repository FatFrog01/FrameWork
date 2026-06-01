import 'package:flutter/material.dart';
import './tela_Revisao.dart';

class TelaDetalhes extends StatelessWidget {//A tela pode Mudar de estado
    const TelaDetalhes({super.key});

    @override
    Widget build(BuildContext context) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Tela de Detalhes')
        ),

        body:  SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.info,
                  size: 80,
                  color: Colors.amber,
                ),

                const SizedBox(height: 20),

                const Text(
                  'Você chegou na segunda tela!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 20),

                const Text(
                  'Essa tela foi aberta usando Navigator.push.',
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 20),

                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);//voltar para a página anterior
                  },
                  icon: const Icon(Icons.arrow_back),
                  label: const Text('Voltar'),
                ),
              ],
            ),
          ),
        ),
      );

    }
    //_TelaRevisaoState é onde fica os dados que podem mudar
}


