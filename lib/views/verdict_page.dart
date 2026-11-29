import 'package:flutter/material.dart';

class VerdictPage extends StatelessWidget {
  const VerdictPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pocari Sweat 500ml')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('TUNDA', style: Theme.of(context).textTheme.displaySmall),
          const SizedBox(height: 8),
          const Text('only 16g budget left'),
          const Text('Can drink at 08:10'),
          const SizedBox(height: 16),
          const Text('Sugar: 32g · GL: 28'),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('I drank this'),
          ),
        ],
      ),
    );
  }
}
