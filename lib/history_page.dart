import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryPage extends StatefulWidget {
  const HistoryPage({super.key});

  @override
  State<HistoryPage> createState() => _HistoryPageState();
}

class _HistoryPageState extends State<HistoryPage> {

  List<String> history = [];

  @override
  void initState() {
    super.initState();
    loadHistory();
  }

  Future<void> loadHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getStringList('history') ?? [];

    setState(() {
      history = data.reversed.toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
  appBar: AppBar(
    title: Text("履歴"),
    centerTitle: true,
    toolbarHeight: 80,
    backgroundColor: Colors.orange,
  ),
      body: history.isEmpty
          ? const Center(
              child: Text('まだ履歴はありません'),
            )
          : ListView.builder(
              itemCount: history.length,
              itemBuilder: (context, index) {
                return ListTile(
  leading: const Icon(Icons.restaurant),
  title: Text(history[index].split(' - ')[0]), // 料理名
  subtitle: Text(history[index].split(' - ')[1]), // 日付
);
              },
            ),
    );
  }
}