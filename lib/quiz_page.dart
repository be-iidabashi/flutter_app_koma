import 'package:flutter/material.dart';
import 'dish_logic.dart'; // ロジックをインポート

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestionIndex = 0;

  // ユーザーの回答を格納
  String hunger = '';
  String mood = '';
  String mainFood = '';
  String genre = '';
  String spice = '';
  String cooking = '';
  String budget = '';

  final List<Map<String, dynamic>> questions = [
    {
      'question': '現在の空腹度を選択してください',
      'answers': ['非常に空いている', 'やや空いている', 'あまり空いてない'],
      'key': 'hunger',
      'map': {'非常に空いている': 'high', 'やや空いている': 'normal', 'あまり空いてない': 'light'},
    },
    {
      'question': '本日の気分に最も近いものを選択してください',
      'answers': ['ボリューム重視', 'さっぱり系', '甘いもの'],
      'key': 'mood',
      'map': {'ボリューム重視': 'heavy', 'さっぱり系': 'fish', '甘いもの': 'dessert'},
    },
    {
      'question': '主食の希望を選択してください',
      'answers': ['ごはん系', '麺類', 'パン系'],
      'key': 'mainFood',
      'map': {'ごはん系': 'rice', '麺類': 'noodle', 'パン系': 'bread'},
    },
    {
      'question': '料理ジャンルの希望を選択してください',
      'answers': ['和食', '洋食', 'どっちでも'],
      'key': 'genre',
      'map': {'和食': 'japanese', '洋食': 'western', 'どっちでも': 'none'},
    },
    {
      'question': '辛味に対する耐性を選択してください',
      'answers': ['得意/好き', '普通', '苦手'],
      'key': 'spice',
      'map': {'得意/好き': 'strong', '普通': 'normal', '苦手': 'weak'},
    },
    {
      'question': '本日の調理意欲について選択してください',
      'answers': ['自炊可能', 'できれば調理したくない'],
      'key': 'cooking',
      'map': {'自炊可能': 'yes', 'できれば調理したくない': 'no'},
    },
    {
      'question': '予算感に最も近いものを選択してください',
      'answers': ['できるだけ抑えたい', '標準的', '多少高くても良い'],
      'key': 'budget',
      'map': {'できるだけ抑えたい': 'low', '標準的': 'medium', '多少高くても良い': 'high'},
    },
  ];

  void nextQuestion(String answer) async {
    final key = questions[currentQuestionIndex]['key'];
    final mappedAnswer = questions[currentQuestionIndex]['map'][answer];

    switch (key) {
      case 'hunger':
        hunger = mappedAnswer;
        break;
      case 'mood':
        mood = mappedAnswer;
        break;
      case 'mainFood':
        mainFood = mappedAnswer;
        break;
      case 'genre':
        genre = mappedAnswer;
        break;
      case 'spice':
        spice = mappedAnswer;
        break;
      case 'cooking':
        cooking = mappedAnswer;
        break;
      case 'budget':
        budget = mappedAnswer;
        break;
    }

    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    } else {
      String result = await recommendDish(
        hunger,
        mood,
        mainFood,
        genre,
        spice,
        cooking,
        budget,
      );

      showDialog(
  context: context,
  builder: (context) => AlertDialog(
    title: const Text('診断結果'),

    content: Column(
      mainAxisSize: MainAxisSize.min,
      children: [

        const Text(
          "🍽 今日のおすすめ 🍽",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 20),

        Text(
          result,
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.orange,
          ),
        ),

        const SizedBox(height: 16),

        const Text(
          "今夜はこれで決まり！",
          style: TextStyle(
            fontSize: 16,
          ),
        ),
      ],
    ),

    actions: [
      ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.orange,
        ),
        onPressed: () {
          Navigator.pop(context);
          Navigator.pop(context);
        },
        child: const Text("ホームへ戻る"),
      )
    ],
  ),
);
    }
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = questions[currentQuestionIndex];
    final totalQuestions = questions.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('夕飯診断クイズ'),
        backgroundColor: Colors.orange,
        centerTitle: true,
        toolbarHeight: 80,
      ),

      body: Padding(
  padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center, // ←追加
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [

            // 進捗テキスト
            Text(
              "質問 ${currentQuestionIndex + 1} / $totalQuestions",
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            // 進捗バー
            LinearProgressIndicator(
              value: (currentQuestionIndex + 1) / totalQuestions,
              minHeight: 8,
              color: Colors.orange,
              backgroundColor: Colors.grey,
            ),

            const SizedBox(height: 32),

            // 質問文
            Text(
              currentQuestion['question'],
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // 回答ボタン
            ...currentQuestion['answers'].map<Widget>((answer) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => nextQuestion(answer),
                    child: Text(
                      answer,
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              );
            }).toList(),
          ],
        ),
      ),
    );
  }
}