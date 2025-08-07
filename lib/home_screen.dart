import 'package:flutter/material.dart';
import 'surah_screen.dart';
import 'tasbih_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quran App'),
        centerTitle: true,
        backgroundColor: Colors.green[800],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          buildTile(context, 'Surah Yasin', 'assets/yasin.json'),
          buildTile(context, 'Surah Mulk', 'assets/mulk.json'),
          buildTile(context, 'Surah Kahf', 'assets/kahf.json'),
          const Divider(height: 32),
          ElevatedButton.icon(
            icon: const Icon(Icons.fingerprint),
            label: const Text("Tasbih Counter"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const TasbihScreen()),
              );
            },
          )
        ],
      ),
    );
  }

  Widget buildTile(BuildContext context, String title, String assetPath) {
    return ListTile(
      title: Text(
        title,
        style: const TextStyle(fontSize: 20),
      ),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => SurahScreen(surahName: title, assetPath: assetPath),
          ),
        );
      },
    );
  }
}
