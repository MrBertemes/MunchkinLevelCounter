import 'package:counter/pages/choice.dart';
import 'package:counter/pages/counting.dart';
import 'package:material_ui/material_ui.dart';

void main() => runApp(const MunchkinApp());

class MunchkinApp extends StatelessWidget {
  const MunchkinApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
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
    );
  }
}
