import 'package:material_ui/material_ui.dart';

import 'budget_page.dart';
import 'drinks_page.dart';
import 'journal_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const [BudgetPage(), DrinksPage(), JournalPage()][tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (i) => setState(() => tab = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.pie_chart), label: 'Budget'),
          NavigationDestination(icon: Icon(Icons.local_drink), label: 'Drinks'),
          NavigationDestination(icon: Icon(Icons.bloodtype), label: 'Journal'),
        ],
      ),
    );
  }
}
