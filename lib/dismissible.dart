import 'package:flutter/material.dart';

class DismissibleScreen extends StatefulWidget {
  const DismissibleScreen({super.key});

  @override
  State<DismissibleScreen> createState() => _DismissibleScreenState();
}

class _DismissibleScreenState extends State<DismissibleScreen> {
  List<String> todos = ['รายการที่ 1', 'รายการที่ 2', 'รายการที่ 3'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ปัดเพื่อลบ'),
      ),
      body: ListView.builder(
        itemCount: todos.length,
        itemBuilder: (context, i) {
          final item = todos[i];
          return Dismissible(
            key: ValueKey(item),
            direction: DismissDirection.endToStart,
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(Icons.delete,
              color: Colors.white),
            ),
            onDismissed: (_) {
              setState(() => todos.removeAt(i));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('ลบ "$item"')),
              );
            },
            child: ListTile(title: Text(item)),
          );
        },
      )
    );
  }
}