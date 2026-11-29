import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/drink.dart';
import '../models/risk_engine.dart';
import '../viewmodels/drink_viewmodel.dart';
import '../viewmodels/log_viewmodel.dart';
import 'confirm_drink.dart';
import 'fmt.dart';

class BudgetPage extends StatelessWidget {
  const BudgetPage({super.key});

  // showAdd is for pick a drink from the list and log it
  void showAdd(BuildContext context) {
    final drinks = context.read<DrinkViewModel>().drinks;
    Drink? picked;
    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: const Text('What did you drink?'),
          content: DropdownButton<Drink>(
            isExpanded: true,
            hint: const Text('Select drink'),
            disabledHint: const Text('No drink yet, add it in Drinks tab'),
            value: picked,
            items: [
              for (final d in drinks)
                DropdownMenuItem(value: d, child: Text('${d.name} (${d.sugarG}g)')),
            ],
            onChanged: (d) => setState(() => picked = d),
          ),
          actions: [
            TextButton(
              onPressed: picked == null
                  ? null
                  : () async {
                      final d = picked!;
                      Navigator.pop(dialogContext);
                      if (await confirmDrink(context, d) && context.mounted) {
                        context.read<LogViewModel>().add(d);
                      }
                    },
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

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
      floatingActionButton: FloatingActionButton(
        onPressed: () => showAdd(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
