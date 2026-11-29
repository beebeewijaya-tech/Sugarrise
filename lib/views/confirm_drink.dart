import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/drink.dart';
import '../models/risk_engine.dart';
import '../viewmodels/journal_viewmodel.dart';
import '../viewmodels/log_viewmodel.dart';
import 'fmt.dart';

// confirmDrink is for warn user before log a tunda / hindari drink
Future<bool> confirmDrink(BuildContext context, Drink d) async {
  final r = context.read<LogViewModel>().check(d, context.read<JournalViewModel>().latest);
  if (r.verdict == Verdict.aman || r.verdict == Verdict.batasi) return true;

  final ok = await showDialog<bool>(
    context: context,
    builder: (c) => AlertDialog(
      title: Text(r.verdict == Verdict.hindari ? 'Too high!' : 'Not yet'),
      content: Text([
        r.reason,
        if (r.canDrinkAt != null) 'Can drink at ${fmt(r.canDrinkAt!)}',
      ].join('\n')),
      actions: [
        TextButton(onPressed: () => Navigator.pop(c, false), child: const Text('Cancel')),
        TextButton(onPressed: () => Navigator.pop(c, true), child: const Text('Drink anyway')),
      ],
    ),
  );
  return ok ?? false;
}
