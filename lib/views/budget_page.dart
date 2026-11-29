import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/risk_engine.dart';
import '../viewmodels/log_viewmodel.dart';
import 'fmt.dart';

class BudgetPage extends StatelessWidget {
  const BudgetPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sugar Budget')),
      body: Consumer<LogViewModel>(
        builder: (context, vm, _) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('${vm.remaining.toStringAsFixed(0)}g left of 50g',
                style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: vm.remaining / RiskEngine.dailyBudgetG),
            const SizedBox(height: 24),
            const Text('Last 24 hours'),
            if (vm.recent.isEmpty) const ListTile(title: Text('No drink yet')),
            for (final l in vm.recent)
              ListTile(
                title: Text(l.drinkName),
                subtitle: Text('${l.sugarG}g · ${fmt(l.time)}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => vm.delete(l.id!),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
