import 'package:flutter/material.dart';

class TelaMusic extends StatelessWidget {
  const TelaMusic({super.key});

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
              'Música Atual',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              '"Amor Hospitalar" - Luchkaus',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 30),
            Card(
              child: ListTile(
                leading: const Icon(Icons.music_note),
                title: const Text('Artista'),
                subtitle: const Text('Luchkaus'),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.calendar_today),
                title: const Text('Lançamento'),
                subtitle: const Text('2023'),
              ),
            ),
            Card(
              child: ListTile(
                leading: const Icon(Icons.album),
                title: const Text('Álbum'),
                subtitle: const Text('Amor Hospitalar'),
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
