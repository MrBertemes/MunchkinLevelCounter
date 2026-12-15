import 'package:counter/pages/choice.dart';
import 'package:counter/pages/counting.dart';
import 'package:counter/widgets/theme_toggle.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await loadThemeMode();
  runApp(const MunchkinApp());
}

class MunchkinApp extends StatelessWidget {
  const MunchkinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: themeMode,
      builder: (context, mode, _) => MaterialApp(
        themeMode: mode,
        title: 'Munchkin Level Counter',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorSchemeSeed: Colors.brown, fontFamily: 'Munchkin'),
        darkTheme: ThemeData(
          colorSchemeSeed: Colors.brown,
          brightness: Brightness.dark,
          fontFamily: 'Munchkin',
        ),
        routes: {
          '/': (context) => const Choice(),
          '/count': (context) => Counting(
            numberOfPlayers: ModalRoute.of(context)!.settings.arguments as int,
          ),
        },
      ),
    );
  }
}
