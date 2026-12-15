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

  // A dialog instead of an inline field: the keyboard would squeeze the fixed-height cards.
  Future<void> _rename(BuildContext context) async {
    var text = name;
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Player name'),
        content: TextFormField(
          initialValue: name,
          onChanged: (v) => text = v,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          onFieldSubmitted: (v) => Navigator.pop(context, v),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (result != null && result.trim().isNotEmpty) {
      onNameChanged(result.trim());
    }
  }

  @override
  Widget build(BuildContext context) {
    final won = level >= maxLevel;
    final scheme = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.all(4),
      color: won ? scheme.tertiaryContainer : null,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            InkWell(
              onTap: () => _rename(context),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (won) ...[
                      const Icon(Icons.emoji_events, size: 20),
                      const SizedBox(width: 4),
                    ],
                    Flexible(
                      child: Text(
                        name,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: _Stepper(
                    label: 'Level',
                    value: level,
                    onMinus: level > 1 ? () => onLevelChanged(level - 1) : null,
                    onPlus: won ? null : () => onLevelChanged(level + 1),
                  ),
                ),
                Expanded(
                  child: _Stepper(
                    label: 'Gold',
                    value: gold,
                    onMinus: gold > 0 ? () => onGoldChanged(gold - 100) : null,
                    onPlus: () => onGoldChanged(gold + 100),
                  ),
                ),
              ],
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
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton.filledTonal(
          visualDensity: VisualDensity.compact,
          tooltip: 'Decrease $label',
          onPressed: onMinus,
          icon: const Icon(Icons.remove),
        ),
        Flexible(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(label, style: text.labelSmall),
                Text('$value', style: text.headlineSmall),
              ],
            ),
          ),
        ),
        IconButton.filledTonal(
          visualDensity: VisualDensity.compact,
          tooltip: 'Increase $label',
          onPressed: onPlus,
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }
}
