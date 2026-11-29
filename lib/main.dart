import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'viewmodels/drink_viewmodel.dart';
import 'viewmodels/journal_viewmodel.dart';
import 'viewmodels/log_viewmodel.dart';
import 'views/home_page.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(lazy: false, create: (_) => DrinkViewModel()),
        ChangeNotifierProvider(lazy: false, create: (_) => LogViewModel()),
        ChangeNotifierProvider(lazy: false, create: (_) => JournalViewModel()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Sugarise',
      home: HomePage(),
    );
  }
}
