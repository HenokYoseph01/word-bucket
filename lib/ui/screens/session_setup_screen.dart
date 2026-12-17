import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/database/reading_dao.dart';
import '../../providers/word_provider.dart';
import '../widgets/journal_widgets.dart';
import 'reading_session_screen.dart';

class SessionSetupScreen extends ConsumerStatefulWidget {
  const SessionSetupScreen({super.key});
  @override
  ConsumerState<SessionSetupScreen> createState() => _SessionSetupScreenState();
}

class _SessionSetupScreenState extends ConsumerState<SessionSetupScreen> {
  final _form = GlobalKey<FormState>();
  final _title = TextEditingController();
  final _custom = TextEditingController(text: '25');
  int? _minutes = 25;
  bool _saving = false;
  String? _error;
  @override
  void dispose() {
    _title.dispose();
    _custom.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    if (_saving || !_form.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      final database = ref.read(databaseProvider);
      final existing = await database.getActiveSession();
      final id =
          existing?.id ??
          await database.startReadingSession(
            title: _title.text,
            targetMinutes: _minutes ?? int.parse(_custom.text),
          );
      if (!mounted) return;
      if (existing != null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Your current reading session is still open.'),
          ),
        );
      }
      Navigator.of(context).pushReplacement<void, void>(
        MaterialPageRoute(builder: (_) => ReadingSessionScreen(sessionId: id)),
      );
    } catch (_) {
      if (mounted) {
        setState(() => _error = 'Could not start a session. Please try again.');
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Start a session')),
    body: SafeArea(
      child: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const JournalLabel('Read elsewhere'),
            const SizedBox(height: 12),
            Text(
              'Make a little room\nfor reading.',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            const Text(
              'A quiet timer for a physical book or another app. Wordbucket does not display that content or block notifications.',
            ),
            const SizedBox(height: 24),
            TextFormField(
              controller: _title,
              maxLength: 160,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Title or source (optional)',
                hintText: 'A book, manga, or article',
              ),
            ),
            const SizedBox(height: 24),
            const JournalLabel('How long would you like?'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final minutes in [10, 25, 45])
                  ChoiceChip(
                    label: Text('$minutes min'),
                    selected: _minutes == minutes,
                    onSelected: _saving
                        ? null
                        : (_) => setState(() => _minutes = minutes),
                  ),
                ChoiceChip(
                  label: const Text('Custom'),
                  selected: _minutes == null,
                  onSelected: _saving
                      ? null
                      : (_) => setState(() => _minutes = null),
                ),
              ],
            ),
            if (_minutes == null) ...[
              const SizedBox(height: 16),
              TextFormField(
                controller: _custom,
                keyboardType: TextInputType.number,
                inputFormatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  LengthLimitingTextInputFormatter(3),
                ],
                decoration: const InputDecoration(
                  labelText: 'Minutes',
                  helperText: 'Choose 1 to 720 minutes',
                ),
                validator: (value) {
                  final n = int.tryParse(value ?? '');
                  return n == null || n < 1 || n > 720
                      ? 'Enter 1 to 720 minutes.'
                      : null;
                },
              ),
            ],
            const SizedBox(height: 28),
            const JournalPaper(
              child: Text(
                'Words saved while this timer is running are immediately added to your bucket and linked to this session.\n\nUse Bucketify, Quick Settings, or the floating Reading Companion. You can leave Wordbucket; the timer keeps going. Pause it when you take a break.',
              ),
            ),
            const SizedBox(height: 24),
            if (_error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: Text(
                  _error!,
                  style: TextStyle(color: Theme.of(context).colorScheme.error),
                ),
              ),
            FilledButton.icon(
              onPressed: _saving ? null : _start,
              icon: const Icon(Icons.play_arrow_rounded),
              label: Text(_saving ? 'Starting…' : 'Start reading'),
            ),
            const SizedBox(height: 12),
            const Text(
              'Your target is a gentle goal. The timer continues after you reach it.',
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    ),
  );
}
