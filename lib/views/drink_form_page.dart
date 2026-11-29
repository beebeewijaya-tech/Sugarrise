import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/drink.dart';
import '../viewmodels/drink_viewmodel.dart';

class DrinkFormPage extends StatefulWidget {
  final Drink? drink;

  const DrinkFormPage({super.key, this.drink});

  @override
  State<DrinkFormPage> createState() => _DrinkFormPageState();
}

class _DrinkFormPageState extends State<DrinkFormPage> {
  late final name = TextEditingController(text: widget.drink?.name);
  late final volume = TextEditingController(text: widget.drink?.volumeMl.toString());
  late final sugar = TextEditingController(text: widget.drink?.sugarG.toString());
  late final carbs = TextEditingController(text: widget.drink?.carbsG.toString());
  late final gi = TextEditingController(text: widget.drink?.gi.toString());

  // save is for add or update the drink
  void save() {
    final v = int.tryParse(volume.text);
    final s = double.tryParse(sugar.text);
    final c = double.tryParse(carbs.text);
    final g = int.tryParse(gi.text);
    if (name.text.isEmpty || v == null || s == null || c == null || g == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Please fill all field')));
      return;
    }
    final d = Drink(id: widget.drink?.id, name: name.text, volumeMl: v, sugarG: s, carbsG: c, gi: g);
    final vm = context.read<DrinkViewModel>();
    widget.drink == null ? vm.add(d) : vm.update(d);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.drink == null ? 'Add Drink' : 'Edit Drink'),
        actions: [
          if (widget.drink != null)
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                context.read<DrinkViewModel>().delete(widget.drink!.id!);
                Navigator.pop(context);
              },
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(controller: name, decoration: const InputDecoration(labelText: 'Name')),
          TextField(controller: volume, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Volume (ml)')),
          TextField(controller: sugar, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Sugar (g)')),
          TextField(controller: carbs, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Carbs (g)', helperText: 'Total carbohydrate from the label')),
          TextField(controller: gi, keyboardType: TextInputType.number, decoration: const InputDecoration(labelText: 'Glycemic Index (GI)', helperText: '0-100, how fast sugar goes to blood. Isotonic ~85, milk coffee ~50', helperMaxLines: 2)),
          const SizedBox(height: 16),
          FilledButton(onPressed: save, child: const Text('Save')),
        ],
      ),
    );
  }
}
