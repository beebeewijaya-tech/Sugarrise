import 'package:flutter/material.dart';

import 'drink_form_page.dart';
import 'verdict_page.dart';

class DrinksPage extends StatelessWidget {
  const DrinksPage({super.key});

  @override
  Widget build(BuildContext context) {
    final drinks = [
      {'name': 'Pocari Sweat 500ml', 'sugar': 32.0},
      {'name': 'Teh Pucuk 350ml', 'sugar': 18.0},
      {'name': 'Good Day Cappuccino 250ml', 'sugar': 20.0},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Drinks')),
      body: ListView(
        children: [
          for (final d in drinks)
            ListTile(
              title: Text('${d['name']}'),
              subtitle: Text('${d['sugar']}g sugar'),
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(builder: (_) => const VerdictPage())),
              trailing: IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const DrinkFormPage())),
              ),
            ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => const DrinkFormPage())),
        child: const Icon(Icons.add),
      ),
    );
  }
}
