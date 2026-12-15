import 'package:material_ui/material_ui.dart';

const maxLevel = 10;

class Player extends StatelessWidget {
  final String name;
  final int level;
  final int gold;
  final ValueChanged<String> onNameChanged;
  final ValueChanged<int> onLevelChanged;
  final ValueChanged<int> onGoldChanged;

  const Player({
    super.key,
    required this.name,
    required this.level,
    required this.gold,
    required this.onNameChanged,
    required this.onLevelChanged,
    required this.onGoldChanged,
  });

  @override
  Widget build(BuildContext context) {
    final won = level >= maxLevel;
    return Card(
      elevation: 4,
      color: won ? Colors.amber.shade200 : null,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
        child: Column(
          children: [
            TextFormField(
              initialValue: name,
              onChanged: onNameChanged,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
              decoration: InputDecoration(
                border: InputBorder.none,
                suffixIcon: won ? const Icon(Icons.emoji_events) : null,
              ),
            ),
            _Stepper(
              label: 'Level',
              value: level,
              onMinus: level > 1 ? () => onLevelChanged(level - 1) : null,
              onPlus: won ? null : () => onLevelChanged(level + 1),
            ),
            const SizedBox(height: 8),
            _Stepper(
              label: 'Gold',
              value: gold,
              onMinus: gold > 0 ? () => onGoldChanged(gold - 100) : null,
              onPlus: () => onGoldChanged(gold + 100),
            ),
          ],
        ),
      ),
    );
  }
}

class _Stepper extends StatelessWidget {
  final String label;
  final int value;
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;

  const _Stepper({
    required this.label,
    required this.value,
    this.onMinus,
    this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton.filledTonal(
          tooltip: 'Decrease $label',
          onPressed: onMinus,
          icon: const Icon(Icons.remove),
        ),
        Column(
          children: [
            Text(label, style: text.labelMedium),
            Text('$value', style: text.headlineMedium),
          ],
        ),
        IconButton.filledTonal(
          tooltip: 'Increase $label',
          onPressed: onPlus,
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}
