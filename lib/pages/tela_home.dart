import 'package:flutter/material.dart';
import '../widgets/card_icone.dart';
import 'tela_perfil.dart';

class TelaHome extends StatefulWidget {
  const TelaHome({super.key});

  @override
  State<TelaHome> createState() => _TelaHomeState();
}

class _TelaHomeState extends State<TelaHome> {
  String mensagem = 'Clique em um botão para ver a mensagem';

  void mudarMensagem(String novaMensagem) {
    setState(() {
      mensagem = novaMensagem;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Meu App de Ícones'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Bem-vindo ao aplicativo!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Escolha uma das opções abaixo:',
              style: TextStyle(
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                mensagem,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            CardIcone(
              icone: Icons.person,
              titulo: 'Perfil',
              descricao: 'Veja as informações do usuário.',
              textoBotao: 'Ver perfil',
              cor: Colors.blue,
              onPressed: () {
                navigator.push(context,
                    MaterialPageRoute(builder: (context) => TelaPerfil()));
              },
            ),
            CardIcone(
              icone: Icons.settings,
              titulo: 'Configurações',
              descricao: 'Altere as preferências do aplicativo.',
              textoBotao: 'Configurar',
              cor: Colors.green,
              onPressed: () {
               navigator.push(context,
                    MaterialPageRoute(builder: (context) => TelaConfiguracao()));
              },
            ),
            CardIcone(
              icone: Icons.favorite,
              titulo: 'Favoritos',
              descricao: 'Veja seus itens favoritos.',
              textoBotao: 'Abrir',
              cor: Colors.red,
              onPressed: () {
                navigator.push(context,
                    MaterialPageRoute(builder: (context) => TelaFavorites()));
              },
            ),
            CardIcone(
              icone: Icons.music_note,
              titulo: 'Música',
              descricao: 'Veja a musica que está sendo tocada no momnento.',
              textoBotao: 'Ouvir',
              cor: Colors.blue,
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (context) => TelaMusic()));
              },
              onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    builder: (context) {
                      return Container(
                        padding: const EdgeInsets.all(20),
                        height: 200,
                        child: Column(
                          children: [
                            const Text(
                              'Modal inferior',
                              style: TextStyle(fontSize: 22),
                            ),
                            const Text('Esse modal aparece vindo de baixo.'),
                            ElevatedButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text('Fechar'),
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },

            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          mudarMensagem('Você clicou no botão flutuante');
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
