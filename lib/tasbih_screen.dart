import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TasbihScreen extends StatefulWidget {
  const TasbihScreen({super.key});

  @override
  State<TasbihScreen> createState() => _TasbihScreenState();
}

class _TasbihScreenState extends State<TasbihScreen> {
  int count = 0;

  @override
  void initState() {
    super.initState();
    loadCount();
  }

  Future<void> loadCount() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      count = prefs.getInt('tasbih_count') ?? 0;
    });
  }

  Future<void> saveCount() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt('tasbih_count', count);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tasbih Counter"),
        backgroundColor: Colors.green[800],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('$count', style: const TextStyle(fontSize: 60)),
          const SizedBox(height: 32),
          ElevatedButton(
            onPressed: () {
              setState(() {
                count++;
              });
              saveCount();
            },
            child: const Text('Count +1'),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {
              setState(() {
                count = 0;
              });
              saveCount();
            },
            child: const Text('Reset'),
          ),
        ],
      ),
    );
  }
}
