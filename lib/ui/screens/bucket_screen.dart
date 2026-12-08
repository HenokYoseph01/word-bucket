import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/database/database.dart';
import '../../data/database/word_dao.dart';
import '../../providers/word_provider.dart';
import 'walkthrough_screen.dart';
import '../widgets/definition_sheet.dart';
import '../widgets/word_card.dart';
import '../widgets/journal_widgets.dart';

class BucketScreen extends ConsumerStatefulWidget {
  const BucketScreen({this.lookupOnly = false, this.initialWord, super.key});

  final bool lookupOnly;
  final String? initialWord;

  @override
  ConsumerState<BucketScreen> createState() => _BucketScreenState();
}

class _BucketScreenState extends ConsumerState<BucketScreen>
    with WidgetsBindingObserver {
  final _controller = TextEditingController();
  Timer? _suggestionDebounce;
  List<String> _suggestions = const [];
  int _suggestionRequest = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    ref.read(wordNotifierProvider.notifier).syncHomeWidget();
    if (widget.initialWord != null) {
      _controller.text = widget.initialWord!;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _lookUpWord();
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _suggestionDebounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      ref.invalidate(savedWordsProvider);
      ref.invalidate(savedMeaningsProvider);
      ref.invalidate(dueWordsProvider);
    }
  }

  Future<void> _refreshWords() async {
    ref.invalidate(savedWordsProvider);
    ref.invalidate(savedMeaningsProvider);
    ref.invalidate(dueWordsProvider);
    await Future.wait([
      ref.read(savedWordsProvider.future),
      ref.read(savedMeaningsProvider.future),
      ref.read(dueWordsProvider.future),
    ]);
  }

  Future<void> _lookUpWord() async {
    _suggestionDebounce?.cancel();
    _suggestionRequest++;
    if (_suggestions.isNotEmpty) {
      setState(() => _suggestions = const []);
    }
    FocusScope.of(context).unfocus();
    ref.read(wordNotifierProvider.notifier).lookUp(_controller.text);

    final savedWord = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => const DefinitionSheet(),
    );

    if (!mounted) return;
    ref.read(wordNotifierProvider.notifier).clear();
    if (savedWord == null) return;
    if (widget.lookupOnly) {
      Navigator.pop(context, savedWord);
      return;
    }
    _controller.clear();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('“$savedWord” saved to your bucket.')),
    );
  }

  Future<void> _pasteAndLookUp() async {
    final clipboard = await Clipboard.getData(Clipboard.kTextPlain);
    if (!mounted) return;
    final copiedText = clipboard?.text?.trim();
    if (copiedText == null || copiedText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Copy a word first, then try again.')),
      );
      return;
    }

    final firstPart = copiedText.split(RegExp(r'\s+')).first;
    final word = firstPart.replaceAll(
      RegExp(r"^[^A-Za-z'-]+|[^A-Za-z'-]+$"),
      '',
    );
    if (word.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('The clipboard does not contain a word.')),
      );
      return;
    }

    _controller.text = word;
    await _lookUpWord();
  }

  Future<void> _openLookup() async {
    final saved = await Navigator.of(context).push<String>(
      MaterialPageRoute(builder: (_) => const BucketScreen(lookupOnly: true)),
    );
    if (!mounted || saved == null) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('“$saved” saved to your bucket.')));
  }

  @override
  Widget build(BuildContext context) {
    final wordsAsync = ref.watch(savedWordsProvider);
    final meanings = ref.watch(savedMeaningsProvider).valueOrNull;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: widget.lookupOnly
          ? AppBar(title: const Text('Look up a word'))
          : null,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!widget.lookupOnly) ...[
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const JournalLabel('Your personal word collection'),
                          const SizedBox(height: 6),
                          Text('Bucket', style: theme.textTheme.headlineLarge),
                        ],
                      ),
                    ),
                    IconButton.filledTonal(
                      tooltip: 'Look up a word',
                      onPressed: _openLookup,
                      icon: const Icon(Icons.add),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                TextField(
                  controller: _controller,
                  onChanged: (_) => setState(() {}),
                  decoration: const InputDecoration(
                    hintText: 'Find a saved word or meaning',
                    prefixIcon: Icon(Icons.search),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '${wordsAsync.valueOrNull?.length ?? 0} saved words · a growing vocabulary',
                  style: theme.textTheme.bodySmall,
                ),
              ] else ...[
                const JournalLabel('Follow your curiosity'),
                const SizedBox(height: 12),
                _buildSearchField(),
                if (_suggestions.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  _buildSuggestions(),
                ],
              ],
              const SizedBox(height: 16),
              Expanded(
                child: widget.lookupOnly
                    ? ListView(
                        children: [
                          const SizedBox(height: 24),
                          Icon(
                            Icons.menu_book_outlined,
                            size: 48,
                            color: theme.colorScheme.primary,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'A meaning, then back to reading.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleLarge,
                          ),
                          const SizedBox(height: 12),
                          const Text(
                            'Type a word or paste one you copied. New lookups need an internet connection; saved meanings stay in your bucket.',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          TextButton(
                            onPressed: _openWalkthrough,
                            child: const Text('Discover the ways to Bucketify'),
                          ),
                        ],
                      )
                    : _buildSavedWords(wordsAsync, meanings),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openWalkthrough() {
    Navigator.of(
      context,
    ).push<void>(MaterialPageRoute(builder: (_) => const WalkthroughScreen()));
  }

  Widget _buildSearchField() {
    return TextField(
      controller: _controller,
      textInputAction: TextInputAction.search,
      autocorrect: false,
      decoration: InputDecoration(
        labelText: 'Look up a word',
        hintText: 'Try “ephemeral”',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              tooltip: 'Paste copied word',
              onPressed: _pasteAndLookUp,
              icon: const Icon(Icons.content_paste_rounded),
            ),
            IconButton(
              tooltip: 'Search',
              onPressed: _lookUpWord,
              icon: const Icon(Icons.arrow_forward),
            ),
          ],
        ),
        border: const OutlineInputBorder(),
      ),
      onChanged: _onSearchChanged,
      onSubmitted: (_) => _lookUpWord(),
    );
  }

  void _onSearchChanged(String value) {
    _suggestionDebounce?.cancel();
    final query = value.trim();
    final request = ++_suggestionRequest;

    if (query.length < 2) {
      if (_suggestions.isNotEmpty) {
        setState(() => _suggestions = const []);
      }
      return;
    }

    if (_suggestions.isNotEmpty) {
      setState(() => _suggestions = const []);
    }
    _suggestionDebounce = Timer(const Duration(milliseconds: 350), () async {
      final suggestions = await ref
          .read(wordSuggestionServiceProvider)
          .suggest(query);
      if (!mounted ||
          request != _suggestionRequest ||
          _controller.text.trim() != query) {
        return;
      }
      setState(() => _suggestions = suggestions);
    });
  }

  Widget _buildSuggestions() {
    return Card(
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxHeight: 168),
        child: ListView.builder(
          padding: EdgeInsets.zero,
          shrinkWrap: true,
          itemCount: _suggestions.length,
          itemBuilder: (context, index) {
            final suggestion = _suggestions[index];
            return ListTile(
              dense: true,
              leading: const Icon(Icons.search, size: 20),
              title: Text(suggestion),
              onTap: () {
                _controller.text = suggestion;
                _controller.selection = TextSelection.collapsed(
                  offset: suggestion.length,
                );
                _lookUpWord();
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildSavedWords(
    AsyncValue<List<SavedWord>> wordsAsync,
    List<SavedMeaning>? meanings,
  ) {
    return RefreshIndicator(
      onRefresh: _refreshWords,
      child: wordsAsync.when(
        loading: () =>
            const _ScrollableMessage(child: CircularProgressIndicator()),
        error: (error, stackTrace) => _ScrollableMessage(
          child: Text('Database error: $error', textAlign: TextAlign.center),
        ),
        data: (allWords) {
          final query = _controller.text.trim().toLowerCase();
          final words = allWords
              .where(
                (word) =>
                    word.word.toLowerCase().contains(query) ||
                    (meanings ?? const <SavedMeaning>[]).any(
                      (meaning) =>
                          meaning.word == word.word &&
                          meaning.definition.toLowerCase().contains(query),
                    ),
              )
              .toList();
          if (words.isEmpty && allWords.isNotEmpty) {
            return const _ScrollableMessage(
              child: Text('No saved words match your search.'),
            );
          }
          if (words.isEmpty) {
            return const _ScrollableMessage(
              child: Text(
                'A place for words worth keeping.\nTap + to look up your first word.',
                textAlign: TextAlign.center,
              ),
            );
          }

          return ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            itemCount: words.length,
            separatorBuilder: (context, index) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final savedWord = words[index];
              return Dismissible(
                key: ValueKey(savedWord.word),
                direction: DismissDirection.endToStart,
                confirmDismiss: (_) => _confirmWordRemoval(
                  savedWord,
                  meanings
                          ?.where((meaning) => meaning.word == savedWord.word)
                          .length ??
                      1,
                ),
                onDismissed: (_) => _removeWord(savedWord),
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 24),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.error,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(Icons.delete_outline, color: Colors.white),
                ),
                child: WordCard(
                  word: savedWord.toModel(),
                  meanings:
                      meanings
                          ?.where((meaning) => meaning.word == savedWord.word)
                          .toList(growable: false) ??
                      const [],
                  onDeleteWord: () async {
                    final count =
                        meanings
                            ?.where((meaning) => meaning.word == savedWord.word)
                            .length ??
                        1;
                    if (await _confirmWordRemoval(savedWord, count)) {
                      await _removeWord(savedWord);
                    }
                  },
                  onDeleteMeaning: (meaning) =>
                      _confirmAndRemoveMeaning(savedWord, meaning),
                  onConfirmMeaningDismiss: (meaning) =>
                      _confirmMeaningRemoval(savedWord, meaning),
                  onMeaningDismissed: (meaning) =>
                      _removeMeaning(savedWord, meaning),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<bool> _confirmWordRemoval(SavedWord word, int meaningCount) async {
    return await _showRemovalConfirmation(
          icon: Icons.delete_forever_outlined,
          title: 'Remove “${word.word}”?',
          message: meaningCount > 1
              ? 'This removes the word and all $meaningCount saved meanings from your bucket.'
              : 'This removes the word and its saved meaning from your bucket.',
          actionLabel: 'Remove word',
        ) ??
        false;
  }

  Future<void> _confirmAndRemoveMeaning(
    SavedWord word,
    SavedMeaning meaning,
  ) async {
    final confirmed = await _confirmMeaningRemoval(word, meaning);
    if (!confirmed || !mounted) return;
    await _removeMeaning(word, meaning);
  }

  Future<bool> _confirmMeaningRemoval(
    SavedWord word,
    SavedMeaning meaning,
  ) async {
    return await _showRemovalConfirmation(
          icon: Icons.delete_outline_rounded,
          title: 'Remove this meaning?',
          message: '“${meaning.definition}” will be removed from ${word.word}.',
          actionLabel: 'Remove meaning',
        ) ??
        false;
  }

  Future<void> _removeMeaning(SavedWord word, SavedMeaning meaning) async {
    final snapshot = await ref
        .read(wordNotifierProvider.notifier)
        .deleteMeaningWithUndo(word.word, meaning.id);
    if (!mounted || snapshot == null) return;
    _showUndo(
      message: snapshot.meanings.length == 1
          ? '“${word.word}” removed from your bucket.'
          : 'Meaning removed from “${word.word}”.',
      snapshot: snapshot,
    );
  }

  Future<void> _removeWord(SavedWord word) async {
    final snapshot = await ref
        .read(wordNotifierProvider.notifier)
        .deleteWordWithUndo(word.word);
    if (!mounted || snapshot == null) return;
    _showUndo(
      message: '“${word.word}” removed from your bucket.',
      snapshot: snapshot,
    );
  }

  void _showUndo({
    required String message,
    required DeletedWordSnapshot snapshot,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            ref
                .read(wordNotifierProvider.notifier)
                .restoreDeletedWord(snapshot);
          },
        ),
      ),
    );
  }

  Future<bool?> _showRemovalConfirmation({
    required IconData icon,
    required String title,
    required String message,
    required String actionLabel,
  }) {
    return showModalBottomSheet<bool>(
      context: context,
      useSafeArea: true,
      showDragHandle: true,
      builder: (sheetContext) {
        final colors = Theme.of(sheetContext).colorScheme;
        final systemBottom = MediaQuery.viewPaddingOf(sheetContext).bottom;
        return Padding(
          padding: EdgeInsets.fromLTRB(22, 4, 22, systemBottom + 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: colors.errorContainer,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Icon(icon, color: colors.onErrorContainer),
              ),
              const SizedBox(height: 15),
              Text(
                title,
                textAlign: TextAlign.center,
                style: Theme.of(
                  sheetContext,
                ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                textAlign: TextAlign.center,
                style: Theme.of(sheetContext).textTheme.bodyLarge?.copyWith(
                  color: colors.onSurfaceVariant,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 22),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(sheetContext, false),
                      child: const Text('Keep it'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: colors.error,
                        foregroundColor: colors.onError,
                      ),
                      onPressed: () => Navigator.pop(sheetContext, true),
                      child: Text(actionLabel),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ScrollableMessage extends StatelessWidget {
  const _ScrollableMessage({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            SizedBox(
              height: constraints.maxHeight,
              child: Center(child: child),
            ),
          ],
        );
      },
    );
  }
}
