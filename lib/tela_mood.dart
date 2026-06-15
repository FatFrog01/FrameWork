import 'package:flutter/material.dart';

class TelaMood extends StatefulWidget {
  //A tela pode Mudar de estado
  const TelaMood({super.key});

  @override
  State<TelaMood> createState() => _TelaMoodState();
  //_TelaRevisaoState é onde fica os dados que podem mudar
}

class _TelaMoodState extends State<TelaMood> {
  String mensagem = 'Clique em uma opção'; //vai ser utilizada no setState
  bool expandido = false;

  @override
  Widget build(BuildContext context) {
    // é o metodo que monta a interface
    return Scaffold(
      //É o corpo da aplicação

      appBar: AppBar(
        //É header da nossa aplicação/cabeçalho
        title: const Text('Mood'),
      ),

      body: SafeArea(
        //Proteger o conteudo de area notch(bordas, câmera )
        child: Padding(
          //cria espaço
          padding: const EdgeInsets.all(20),
          child: Column(
            //Organixza os widgets na vertical
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              //children é só aceito em row e Column

              const Text(
                'Como está se sentindo?',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),

              const SizedBox(height: 10),

              AnimatedContainer(
                duration: Duration(seconds: 1),
                //funciona como uma caixa para mexer no estilo
                width: 250,
                height: expandido ? 200 : 150, //limita largura
                padding: const EdgeInsets.all(16), //cria espaço
                margin: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: expandido ? Colors.blue.shade200 : Colors.blue.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  mensagem,
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),


              Row(
                // componetes em uma linha
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.yellow,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      elevation: 4,
                    ),
                    onPressed: () {
                      setState(() {
                        mensagem = 'Você está feliz';
                        expandido = true;        
                      });
                    },
                    child: const Text('Feliz'),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      elevation: 4,
                    ),
                    onPressed: () {
                      setState(() {
                        mensagem = 'Você esta triste';
                        expandido = true;  
                        
                      });
                    },
                    child: const Text('Triste'),
                  ),
                  ElevatedButton(//botao com um icone juntos
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 14,
                      ),
                      elevation: 4,
                    ),
                    onPressed: () {
                      setState(() {
                        mensagem = 'Você esta com raiva';
                        expandido = true; 
                    });
                    },

                    child: const Text('Raiva'),
                  ),
                ],
              ),

              const SizedBox(height: 20),


            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        //botão flutuante
        onPressed: () {
          // ação executada
          setState(() {
            //atualiza a variavel
            mensagem = 'Você clicou no botão flutuante';
          });
        },

        child: const Icon(Icons.add), //add icone "mais"
      ),
    );
  }
}
