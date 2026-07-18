import 'package:flutter/material.dart';

class FaqScreen extends StatelessWidget {
  FaqScreen({super.key});

  final List<Map<String, String>> faqs = [
    {'q': 'รักแท้นั่นคืออะไร?', 'a': 'ตับไตใส่พุง....'},
    {'q': 'ใช้ภาษาอะไรในการเขียน?', 'a': 'Flutter ใช้ภาษา Dart ในการพัฒนาแอปพลิเคชัน'},
    {'q': 'รันบนแพลตฟอร์มไหนได้บ้าง?', 'a': 'สามารถรันได้ทั้ง iOS, Android, Web, Windows, Mac และ Linux'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายการพับ-ขยาย'),
      ),
      body: ListView(
        children: faqs.map((f) {
          return Card(
            child: ExpansionTile(
              leading: const Icon(Icons.help_outline),
              title: Text(f['q']!,
                  style: const TextStyle(
                      fontWeight: FontWeight.w600)),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                      16, 0, 16, 16),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(f['a']!),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      )
    );
  }
}