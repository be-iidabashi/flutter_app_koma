import 'dart:math';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/intl.dart';

Future<String> recommendDish(
  String hunger,
  String mood,
  String mainFood,
  String genre,
  String spice,
  String cooking,
  String budget,
) async {

  List<String> highPriority = [];
  List<String> midPriority = [];
  List<String> lowPriority = [];

  // =================
  // 高優先（mood + mainFood）
  // =================
  if (mood == 'dessert') {
    String mainDish = '';
    if (mainFood == 'rice') mainDish = 'オムライス';
    if (mainFood == 'noodle') mainDish = 'カルボナーラ';
    if (mainFood == 'bread') mainDish = 'ホットサンド';

    final desserts = [
      'ミニパフェ',
      'チーズケーキ',
      'プリン',
      'アイスクリーム'
    ];

    for (var d in desserts) {
      highPriority.add('$mainDish ＋ $d');
    }
  }

  if (mood == 'fish') {
    if (mainFood == 'rice') {
      highPriority.addAll(['焼き魚定食', 'アジフライ定食', 'しらす丼']);
    }
    if (mainFood == 'noodle') {
      highPriority.addAll(['ざるそば', '冷やしうどん', 'そうめん']);
    }
    if (mainFood == 'bread') {
      highPriority.addAll(['BLTサンド', 'ツナサンド', 'たまごサンド']);
    }
  }

  if (mood == 'heavy') {
    if (mainFood == 'rice') {
      highPriority.addAll(['とんかつ定食','唐揚げ定食','ハンバーグ定食','親子丼','カツ丼']);
    }
    if (mainFood == 'noodle') {
      highPriority.addAll(['味噌ラーメン','醤油ラーメン','担々麺','焼きそば']);
    }
    if (mainFood == 'bread') {
      highPriority.addAll(['ハンバーガー','ホットドッグ','ピザトースト']);
    }
  }

  // =================
  // 中優先（hunger / genre / budget）
  // =================
  if (hunger == 'high') {
    midPriority.addAll(['カツ丼','ラーメン','カレーライス']);
  }
  if (hunger == 'light') {
    midPriority.addAll(['おにぎりセット','サンドイッチ','そば']);
  }
  if (genre == 'japanese') {
    midPriority.addAll(['生姜焼き定食','親子丼','天ぷら定食']);
  }
  if (genre == 'western') {
    midPriority.addAll(['ハンバーグプレート','オムライス','ナポリタン']);
  }
  if (budget == 'low') {
    midPriority.addAll(['卵かけご飯','焼きそば','チャーハン']);
  }
  if (budget == 'high') {
    midPriority.addAll(['ステーキ','寿司','うな重']);
  }

  // =================
  // 低優先（cooking / spice）
  // =================
  if (cooking == 'yes') {
    lowPriority.addAll(['チャーハン','オムライス','焼きそば']);
  }
  if (cooking == 'no') {
    lowPriority.addAll(['ラーメン','牛丼','カレーライス']);
  }
  if (spice == 'strong') {
    lowPriority.addAll(['麻婆豆腐定食','辛味噌ラーメン','スパイシーカレー']);
  }

  // =================
  // 優先順位決定
  // =================
  List<String> finalCandidates = [];
  if (highPriority.isNotEmpty) {
    finalCandidates = highPriority;
  } else if (midPriority.isNotEmpty) {
    finalCandidates = midPriority;
  } else {
    finalCandidates = lowPriority;
  }

  // fallback
  if (finalCandidates.isEmpty) {
    finalCandidates = ['カレーライス','ハンバーグ定食','親子丼','ラーメン'];
  }

  // =================
  // 最終候補からランダムに選択
  // =================
  final result = finalCandidates[Random().nextInt(finalCandidates.length)];

  // =================
  // 履歴に日付付きで保存
  // =================
  final prefs = await SharedPreferences.getInstance();
  List<String> history = prefs.getStringList('history') ?? [];

  // 最新7件を除外して重複を避ける
  List<String> recent = history.reversed.take(7).map((e) => e.split(' - ')[0]).toList();
  finalCandidates.removeWhere((dish) => recent.contains(dish));

  // fallback
  if (finalCandidates.isEmpty) {
    finalCandidates = ['カレーライス','ハンバーグ定食','親子丼','ラーメン'];
  }

  // 日付付き履歴に保存
  final now = DateTime.now();
  final formatter = DateFormat('yyyy/MM/dd HH:mm');
  final dateString = formatter.format(now);

  final historyItem = '$result - $dateString';
  history.add(historyItem);

  if (history.length > 20) {
    history.removeAt(0);
  }

  await prefs.setStringList('history', history);

  return result;
}