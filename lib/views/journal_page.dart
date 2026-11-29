import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/glucose_reading.dart';
import '../viewmodels/journal_viewmodel.dart';
import 'fmt.dart';

class JournalPage extends StatelessWidget {
  const JournalPage({super.key});

  // showForm is for open add / edit reading dialog
  void showForm(BuildContext context, [GlucoseReading? r]) {
    final vm = context.read<JournalViewModel>();
    final input = TextEditingController(text: (r ?? vm.latest)?.mgdl.toString());
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Glucose (mg/dL)'),
        content: TextField(controller: input, keyboardType: TextInputType.number, autofocus: true),
        actions: [
          TextButton(
            onPressed: () {
              final v = int.tryParse(input.text);
              if (v == null || !GlucoseReading.isValid(v)) {
                ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Value must be 20 - 600')));
                return;
              }
              r == null ? vm.add(v) : vm.update(r, v);
              Navigator.pop(dialogContext);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Glucose Journal')),
      body: Consumer<JournalViewModel>(
        builder: (context, vm, _) => ListView(
          children: [
            if (vm.readings.isEmpty) const ListTile(title: Text('No reading yet')),
            for (final r in vm.readings)
              ListTile(
                title: Text('${r.mgdl} mg/dL'),
                subtitle: Text(fmt(r.time)),
                onTap: () => showForm(context, r),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () => vm.delete(r.id!),
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => showForm(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
