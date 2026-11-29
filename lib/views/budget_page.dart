import 'package:flutter/material.dart';

class BudgetPage extends StatelessWidget {
  const BudgetPage({super.key});

  @override
  Widget build(BuildContext context) {
    final logs = [
      {'name': 'Teh Pucuk 350ml', 'sugar': 18.0, 'time': '08:10'},
      {'name': 'Nescafe Original 220ml', 'sugar': 16.0, 'time': '13:30'},
    ];
    const left = 16.0;

    return Scaffold(
      appBar: AppBar(title: const Text('Sugar Budget')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('${left.toStringAsFixed(0)}g left of 50g',
              style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          const LinearProgressIndicator(value: left / 50),
          const SizedBox(height: 24),
          const Text('Last 24 hours'),
          for (final l in logs)
            ListTile(
              title: Text('${l['name']}'),
              subtitle: Text('${l['sugar']}g · ${l['time']}'),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () {},
              ),
            ),
        ],
      ),
    );
  }
}
