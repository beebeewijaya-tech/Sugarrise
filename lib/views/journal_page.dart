import 'package:flutter/material.dart';

class JournalPage extends StatelessWidget {
  const JournalPage({super.key});

  // showForm is for open add / edit reading dialog
  void showForm(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Glucose (mg/dL)'),
        content: const TextField(keyboardType: TextInputType.number),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final readings = [
      {'mgdl': 142, 'time': '29/11 07:00'},
      {'mgdl': 168, 'time': '28/11 19:30'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Glucose Journal')),
      body: ListView(
        children: [
          for (final r in readings)
            ListTile(
              title: Text('${r['mgdl']} mg/dL'),
              subtitle: Text('${r['time']}'),
              onTap: () => showForm(context),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {},
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showForm(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
