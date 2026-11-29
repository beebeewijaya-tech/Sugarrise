import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../viewmodels/drink_viewmodel.dart';
import 'drink_form_page.dart';
import 'verdict_page.dart';

class DrinksPage extends StatelessWidget {
  const DrinksPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Drinks')),
      body: Consumer<DrinkViewModel>(
        builder: (context, vm, _) => ListView(
          children: [
            for (final d in vm.drinks)
              ListTile(
                title: Text(d.name),
                subtitle: Text('${d.sugarG}g sugar · Glycemic Load ${d.glycemicLoad.toStringAsFixed(0)}'),
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => VerdictPage(drink: d))),
                trailing: IconButton(
                  icon: const Icon(Icons.edit),
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => DrinkFormPage(drink: d))),
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
            context, MaterialPageRoute(builder: (_) => const DrinkFormPage())),
        child: const Icon(Icons.add),
      ),
    );
  }
}
