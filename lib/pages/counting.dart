import 'package:counter/widgets/player.dart';
import 'package:flutter/services.dart';
import 'package:counter/widgets/theme_toggle.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class Counting extends StatefulWidget {
  final int numberOfPlayers;
  const Counting({super.key, required this.numberOfPlayers});

  @override
  State<Counting> createState() => _CountingState();
}

enum Seat { bottom, left, top, right }

// Desk mode seats, clockwise from the bottom edge. Long sides take two players first.
const deskSeats = {
  3: [Seat.bottom, Seat.left, Seat.right],
  4: [Seat.bottom, Seat.left, Seat.top, Seat.right],
  5: [Seat.bottom, Seat.left, Seat.left, Seat.right, Seat.right],
  6: [Seat.bottom, Seat.left, Seat.left, Seat.top, Seat.right, Seat.right],
};

class _CountingState extends State<Counting> {
  bool _desk = false;
  late final List<String> _names = List.generate(
    widget.numberOfPlayers,
    (i) => 'Player ${i + 1}',
  );
  late List<int> _levels;
  late List<int> _gold;

  @override
  void initState() {
    super.initState();
    _reset();
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([]);
    WakelockPlus.disable();
    super.dispose();
  }

  void _setDesk(bool on) {
    // A phone lying flat on the table would otherwise rotate at random.
    SystemChrome.setPreferredOrientations(
      on ? [DeviceOrientation.portraitUp] : [],
    );
    // Nobody touches the phone for long stretches while it lies on the table.
    WakelockPlus.toggle(enable: on);
    setState(() => _desk = on);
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

  Widget _player(int i) => Player(
    name: _names[i],
    level: _levels[i],
    gold: _gold[i],
    onNameChanged: (v) => setState(() => _names[i] = v),
    onLevelChanged: (v) => setState(() => _levels[i] = v),
    onGoldChanged: (v) => setState(() => _gold[i] = v),
  );

  // Each card is rotated so its text faces the player sitting on that side.
  Widget _deskBody() {
    final seats = deskSeats[widget.numberOfPlayers]!;
    List<int> at(Seat s) => [
      for (var i = 0; i < seats.length; i++)
        if (seats[i] == s) i,
    ];
    Widget side(List<int> players, int quarterTurns) => Expanded(
      child: Column(
        children: [
          for (final i in players)
            Expanded(
              child: RotatedBox(quarterTurns: quarterTurns, child: _player(i)),
            ),
        ],
      ),
    );
    final left = at(Seat.left).reversed.toList(); // clockwise = bottom to top
    final right = at(Seat.right);
    return Column(
      children: [
        for (final i in at(Seat.top))
          Expanded(
            flex: 2,
            child: RotatedBox(quarterTurns: 2, child: _player(i)),
          ),
        Expanded(
          flex: 6,
          child: Row(
            children: [
              if (left.isNotEmpty) side(left, 1),
              IconButton.filledTonal(
                tooltip: 'Exit desk mode',
                icon: const Icon(Icons.close),
                onPressed: () => _setDesk(false),
              ),
              if (right.isNotEmpty) side(right, 3),
            ],
          ),
        ),
        for (final i in at(Seat.bottom)) Expanded(flex: 2, child: _player(i)),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _desk
          ? null
          : AppBar(
              title: const Text('Munchkin'),
              actions: [
                IconButton(
                  tooltip: 'Desk mode',
                  icon: const Icon(Icons.table_restaurant),
                  onPressed: () => _setDesk(true),
                ),
                const ThemeToggle(),
                IconButton(
                  tooltip: 'New game',
                  icon: const Icon(Icons.restart_alt),
                  onPressed: _confirmReset,
                ),
              ],
            ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: _desk
              ? _deskBody()
              // Every player gets an equal share of the screen, so all of them are always visible.
              : Column(
                  children: [
                    for (var i = 0; i < widget.numberOfPlayers; i++)
                      Expanded(child: _player(i)),
                  ],
                ),
        ),
      ),
    );
  }
}
