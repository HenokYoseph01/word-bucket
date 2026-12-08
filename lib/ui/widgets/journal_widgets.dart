import 'package:flutter/material.dart';

/// A small margin label shared by the journal screens and definition sheet.
class JournalLabel extends StatelessWidget {
  const JournalLabel(this.text, {super.key});
  final String text;
  @override
  Widget build(BuildContext context) => Text(
    text.toUpperCase(),
    style: Theme.of(context).textTheme.labelSmall?.copyWith(
      letterSpacing: 1.6,
      fontWeight: FontWeight.w700,
      color: Theme.of(context).colorScheme.onSurfaceVariant,
    ),
  );
}

class JournalPaper extends StatelessWidget {
  const JournalPaper({required this.child, super.key});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        border: Border.all(color: colors.outlineVariant),
        borderRadius: BorderRadius.circular(5),
        boxShadow: [
          BoxShadow(
            color: colors.surfaceContainerHighest,
            offset: const Offset(2, 3),
            spreadRadius: 0,
          ),
        ],
      ),
      child: Padding(padding: const EdgeInsets.all(22), child: child),
    );
  }
}

/// Gentle loading motion, with a still book when system animations are disabled.
class DictionaryLoadingMark extends StatefulWidget {
  const DictionaryLoadingMark({super.key});
  @override
  State<DictionaryLoadingMark> createState() => _DictionaryLoadingMarkState();
}

class _DictionaryLoadingMarkState extends State<DictionaryLoadingMark>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  );
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.stop();
      _controller.value = 0.5;
    } else {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: AnimatedBuilder(
      animation: _controller,
      builder: (context, _) => Transform.translate(
        offset: Offset(0, -4 * _controller.value),
        child: Icon(
          Icons.menu_book_outlined,
          size: 48,
          color: Theme.of(context).colorScheme.primary,
        ),
      ),
    ),
  );
}
