import 'package:flutter/material.dart';
import 'about_page.dart';
import 'history_page.dart';
import 'quiz_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
  preferredSize: const Size.fromHeight(80),
  child: AppBar(
    backgroundColor: Colors.orange,
    automaticallyImplyLeading: false,

    flexibleSpace: SafeArea(
      child: Stack(
        children: [
          // 🔹 タイトル（完全中央）
          const Center(
            child: Text(
              '今晩なに食べる？',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          // 🔹 左ボタン
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              icon: const Icon(Icons.info_outline),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const AboutPage(),
                  ),
                );
              },
            ),
          ),

          // 🔹 右ボタン
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              icon: const Icon(Icons.history),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const HistoryPage(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    ),
  ),
),


      body: Stack(
  children: [

    Positioned.fill(
      child: Image.asset(
        'assets/images/yuuhann.jpg',
        fit: BoxFit.cover,
      ),
    ),

    Container(
      color: Colors.black.withOpacity(0.4),
    ),

          // 🔹 上に重ねるコンテンツ
          SafeArea(
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    '今晩なに食べる？',
                    style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Colors.white, // ← 白にすると見やすい
                    ),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
  width: 250,
  height: 60,
  child: ElevatedButton(
    style: ElevatedButton.styleFrom(
      backgroundColor: Colors.orange,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      elevation: 8,
    ),
    onPressed: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const QuizPage(),
        ),
      );
    },
    child: const Text(
      "クイズスタート 🍽",
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
  ),
),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}