import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  appBar: AppBar(
    title: Text("このアプリについて"),
    centerTitle: true,
    toolbarHeight: 80,
    backgroundColor: Colors.orange,
  ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min, // ← 縦方向も中央に寄せる
            crossAxisAlignment: CrossAxisAlignment.center,
            children: const [
              Text(
                '🍽 今晩なに食べる？',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              Text(
                'このアプリは、今晩の夕飯に迷ったあなたのためのクイズアプリです。\n'
                'いくつかの質問に答えるだけで、今の気分に合った夕飯を提案します。',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 24),
              Text(
                '📱 使い方',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                '1. 「クイズをスタート」を押す\n'
                '2. 質問に答える\n'
                '3. 今日のおすすめ夕飯を見る',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
