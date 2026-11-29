import 'package:flutter/material.dart';

class DrinkFormPage extends StatelessWidget {
  const DrinkFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Drink'),
        actions: [
          IconButton(icon: const Icon(Icons.delete), onPressed: () {}),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TextField(decoration: InputDecoration(labelText: 'Name')),
          const TextField(decoration: InputDecoration(labelText: 'Volume (ml)')),
          const TextField(decoration: InputDecoration(labelText: 'Sugar (g)')),
          const TextField(decoration: InputDecoration(labelText: 'Carbs (g)')),
          const TextField(decoration: InputDecoration(labelText: 'GI')),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }
}
