import 'package:flutter/material.dart';

class TelaFavorites extends StatelessWidget {
  const TelaFavorites({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const CircleAvatar(
              radius: 60,
              backgroundColor: Colors.deepPurple,
              child: Icon(
                Icons.person,
                size: 70,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Favoritos',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Aqui estão seus itens favoritos!',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),
            Card(
              child: ListTile(
                leading: const Icon(Icons.gamepad),
                title: const Text('Jogo Favorito'),
                subtitle: const Text('Forca 3D'),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.person),
                title: const Text('Pessoa Favorita'),
                subtitle: const Text('André'),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.location_on),
                title: const Text('Lugar Favorito'),
                subtitle: const Text('Sobe e desce'),
              ),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                  Navigator.push(context,
                    MaterialPageRoute(builder: (context) => TelaHome()));
              },
              icon: const Icon(Icons.edit),
              label: const Text('Voltar'),
            ),
          ],
        ),
      ),
    );
  }
}
