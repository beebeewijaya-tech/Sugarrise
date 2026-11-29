import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/drink.dart';
import '../viewmodels/journal_viewmodel.dart';
import '../viewmodels/log_viewmodel.dart';
import 'fmt.dart';

class VerdictPage extends StatelessWidget {
  final Drink drink;

  const VerdictPage({super.key, required this.drink});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(drink.name)),
      body: Consumer2<LogViewModel, JournalViewModel>(
        builder: (context, logVm, journalVm, _) {
          final r = logVm.check(drink, journalVm.latest);
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(r.verdict.name.toUpperCase(),
                  style: Theme.of(context).textTheme.displaySmall),
              const SizedBox(height: 8),
              Text(r.reason),
              if (r.canDrinkAt != null) Text('Can drink at ${fmt(r.canDrinkAt!)}'),
              const SizedBox(height: 16),
              Text('Sugar: ${drink.sugarG}g · Glycemic Load: ${drink.glycemicLoad.toStringAsFixed(0)} (GI ${drink.gi})'),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () {
                  logVm.add(drink);
                  Navigator.pop(context);
                },
                child: const Text('I drank this'),
              ),
            ],
          );
        },
      ),
    );
  }
}
