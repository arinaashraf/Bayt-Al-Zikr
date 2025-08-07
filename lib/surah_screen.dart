import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SurahScreen extends StatefulWidget {
  final String surahName;
  final String assetPath;

  const SurahScreen({super.key, required this.surahName, required this.assetPath});

  @override
  State<SurahScreen> createState() => _SurahScreenState();
}

class _SurahScreenState extends State<SurahScreen> {
  late ScrollController _scrollController;
  List<String> verses = [];
  int? bookmarkedIndex;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    loadSurah();
  }

  Future<void> loadSurah() async {
    final jsonString = await rootBundle.loadString(widget.assetPath);
    final jsonData = json.decode(jsonString);
    final Map<String, dynamic> verseMap = Map<String, dynamic>.from(jsonData['text']);
    final sortedKeys = verseMap.keys.toList()
      ..sort((a, b) => int.parse(a).compareTo(int.parse(b)));
    verses = sortedKeys.map((key) => verseMap[key].toString()).toList();

    final prefs = await SharedPreferences.getInstance();
    bookmarkedIndex = prefs.getInt(widget.assetPath);

    if (bookmarkedIndex != null) {
      _askToResume(bookmarkedIndex!);
    } else {
      setState(() {}); // just refresh
    }
  }

  void _askToResume(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Continue Reading?'),
        content: Text('Resume from verse ${index + 1}?'),
        actions: [
          TextButton(
            child: const Text('Start Over'),
            onPressed: () {
              Navigator.pop(context);
              setState(() {});
            },
          ),
          TextButton(
            child: const Text('Continue'),
            onPressed: () {
              Navigator.pop(context);
              setState(() {});
              WidgetsBinding.instance.addPostFrameCallback((_) {
                _scrollController.jumpTo(index * 70); // Approximate
              });
            },
          ),
        ],
      ),
    );
  }

  void saveBookmark(int index) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setInt(widget.assetPath, index);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Bookmark saved!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.surahName),
        backgroundColor: Colors.green[800],
        centerTitle: true,
      ),
      body: verses.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : Directionality(
        textDirection: TextDirection.rtl,
        child: ListView.separated(
          controller: _scrollController,
          padding: const EdgeInsets.all(16),
          itemCount: verses.length,
          itemBuilder: (context, index) => GestureDetector(
            onLongPress: () => saveBookmark(index),
            child: Text(
              '${verses[index]} (${index + 1})',
              style: const TextStyle(fontSize: 24, height: 2, fontFamily: 'Lateef'),
            ),
          ),
          separatorBuilder: (_, __) => const SizedBox(height: 16),
        ),
      ),
    );
  }
}
