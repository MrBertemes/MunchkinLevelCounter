import 'package:counter/widgets/theme_toggle.dart';
import 'package:material_ui/material_ui.dart';

class Choice extends StatelessWidget {
  const Choice({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      appBar: AppBar(actions: const [ThemeToggle()]),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                'How many players?',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              for (final n in [3, 4, 5, 6])
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    minimumSize: Size(size.width * 0.5, size.height * 0.12),
                  ),
                  onPressed: () =>
                      Navigator.pushNamed(context, '/count', arguments: n),
                  child: Text('$n', style: const TextStyle(fontSize: 32)),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
