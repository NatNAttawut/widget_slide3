import 'package:flutter/material.dart';

class ChatScreen extends StatelessWidget {
  ChatScreen({super.key});

  final List<Map<String, dynamic>> messages = [
    {'text': 'ทำอะไรอยู่?', 'isMe': true},
    {'text': 'นอน', 'isMe': false},
    {'text': 'กินข้าวไหม', 'isMe': true},
    {'text': 'ร้านไหน', 'isMe': false},
    {'text': 'ทำกินเอง', 'isMe': true},
    {'text': 'ทำอะไรกิน', 'isMe': false},
    {'text': 'ไม่รู้', 'isMe': true},
    {'text': 'แล้วถามทำไม', 'isMe': false},
    {'text': 'ไม่รู้', 'isMe': true},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('หน้าจอแชต'),
        backgroundColor: Colors.blue.shade100,
      ),
      body: SafeArea(
        child: ListView.builder(
          itemCount: messages.length,
          itemBuilder: (context, i) {
            final m = messages[i];
            final isMe = m['isMe'] as bool;
            return Align(
              alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isMe ? Colors.blue.shade400 : Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  m['text'],
                  style:
                      TextStyle(color: isMe ? Colors.white : Colors.black),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}