import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/drink.dart';
import '../models/drink_log.dart';
import '../models/risk_engine.dart';
import '../viewmodels/drink_viewmodel.dart';
import '../viewmodels/journal_viewmodel.dart';
import '../viewmodels/log_viewmodel.dart';
import 'confirm_drink.dart';
import 'fmt.dart';

class BudgetPage extends StatelessWidget {
  const BudgetPage({super.key});

  // showAdd is for pick a drink from the list, add new log or change old log
  void showAdd(BuildContext context, [DrinkLog? log]) {
    final drinks = context.read<DrinkViewModel>().drinks;
    Drink? picked = drinks.where((d) => d.name == log?.drinkName).firstOrNull;
    showDialog(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setState) => AlertDialog(
          title: Text(log == null ? 'What did you drink?' : 'Change drink'),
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
                      if (log != null) {
                        context.read<LogViewModel>().update(log, d);
                      } else if (await confirmDrink(context, d) && context.mounted) {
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
      body: Consumer2<LogViewModel, JournalViewModel>(
        builder: (context, vm, journalVm, _) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final a in vm.advise(journalVm.latest))
              Card(
                color: a.danger
                    ? Theme.of(context).colorScheme.errorContainer
                    : Theme.of(context).colorScheme.tertiaryContainer,
                child: ListTile(
                  leading: Icon(a.danger ? Icons.error : Icons.warning),
                  title: Text(a.title),
                  subtitle: Text(a.text),
                ),
              ),
            const SizedBox(height: 8),
            Text('${vm.remaining.toStringAsFixed(0)}g left of 50g',
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: vm.remaining < 0 ? Theme.of(context).colorScheme.error : null)),
            const SizedBox(height: 8),
            LinearProgressIndicator(
                value: (vm.remaining / RiskEngine.dailyBudgetG).clamp(0, 1)),
            const SizedBox(height: 24),
            const Text('Last 24 hours'),
            if (vm.recent.isEmpty) const ListTile(title: Text('No drink yet')),
            for (final l in vm.recent)
              ListTile(
                title: Text(l.drinkName),
                subtitle: Text('${l.sugarG}g · ${fmt(l.time)}'),
                onTap: () => showAdd(context, l),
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
