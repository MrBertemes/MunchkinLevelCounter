import 'package:counter/widgets/player.dart';
import 'package:material_ui/material_ui.dart';

class Counting extends StatefulWidget {
  final int numberOfPlayers;
  const Counting({super.key, required this.numberOfPlayers});

  @override
  State<Counting> createState() => _CountingState();
}

// State lives here, not in each Player, so scrolling a card off-screen doesn't reset it.
class _CountingState extends State<Counting> {
  late final List<String> _names =
      List.generate(widget.numberOfPlayers, (i) => 'Player ${i + 1}');
  late List<int> _levels;
  late List<int> _gold;

  @override
  void initState() {
    super.initState();
    _reset();
  }

  void _reset() {
    _levels = List.filled(widget.numberOfPlayers, 1);
    _gold = List.filled(widget.numberOfPlayers, 0);
  }

  Future<void> _confirmReset() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('New game?'),
        content: const Text('Every level goes back to 1 and gold to 0.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Reset'),
          ),
        ],
      ),
    );
    if (ok == true) setState(_reset);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Munchkin'),
        actions: [
          IconButton(
            tooltip: 'New game',
            icon: const Icon(Icons.restart_alt),
            onPressed: _confirmReset,
          ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: widget.numberOfPlayers,
        itemBuilder: (context, i) => Player(
          name: _names[i],
          level: _levels[i],
          gold: _gold[i],
          onNameChanged: (v) => _names[i] = v,
          onLevelChanged: (v) => setState(() => _levels[i] = v),
          onGoldChanged: (v) => setState(() => _gold[i] = v),
        ),
      ),
    );
  }
}
