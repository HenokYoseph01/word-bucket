import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/word_provider.dart';
import 'bucket_screen.dart';
import 'settings_screen.dart';
import 'statistics_screen.dart';
import 'today_screen.dart';
import 'read_screen.dart';

class AppShellScreen extends ConsumerStatefulWidget {
  const AppShellScreen({super.key});

  @override
  ConsumerState<AppShellScreen> createState() => _AppShellScreenState();
}

class _AppShellScreenState extends ConsumerState<AppShellScreen> {
  static const _homeIndex = 0;
  late final PageController _pageController;
  int _selectedIndex = _homeIndex;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _homeIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _selectPage(int index) {
    if (index == _selectedIndex) return;
    // A tab tap selects a destination rather than scrolling through other tabs.
    // onPageChanged keeps selection and refresh behavior shared with swipes.
    _pageController.jumpToPage(index);
  }

  void _onPageChanged(int index) {
    if (_selectedIndex == index) return;
    setState(() => _selectedIndex = index);
    if (index == 3) ref.invalidate(reviewStatisticsProvider);
  }

  void _returnHome() {
    _selectPage(_homeIndex);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _selectedIndex == _homeIndex,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _returnHome();
      },
      child: Scaffold(
        body: PageView(
          controller: _pageController,
          onPageChanged: _onPageChanged,
          physics: const BouncingScrollPhysics(),
          children: [
            TodayScreen(
              onOpenBucket: () => _selectPage(2),
              onOpenSettings: () => Navigator.of(context).push<void>(
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              ),
            ),
            const ReadScreen(),
            const BucketScreen(),
            const StatisticsScreen(),
          ],
        ),
        bottomNavigationBar: _JournalNavigation(
          selected: _selectedIndex,
          onSelect: _selectPage,
        ),
      ),
    );
  }
}

class _JournalNavigation extends StatelessWidget {
  const _JournalNavigation({required this.selected, required this.onSelect});
  final int selected;
  final ValueChanged<int> onSelect;
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    const labels = ['Today', 'Read', 'Bucket', 'Progress'];
    const icons = [
      Icons.auto_stories_outlined,
      Icons.menu_book_outlined,
      Icons.bookmarks_outlined,
      Icons.insights_outlined,
    ];
    final radius = BorderRadius.circular(30);
    final reducedMotion = MediaQuery.disableAnimationsOf(context);
    return SafeArea(
      top: false,
      minimum: EdgeInsets.fromLTRB(
        12,
        8,
        12,
        MediaQuery.viewPaddingOf(context).bottom + 24,
      ),
      child: Align(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              boxShadow: [
                BoxShadow(
                  color: colors.shadow.withValues(
                    alpha: colors.brightness == Brightness.dark ? 0.22 : 0.09,
                  ),
                  blurRadius: 24,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Material(
              color: colors.surfaceContainerLow,
              shape: RoundedRectangleBorder(
                borderRadius: radius,
                side: BorderSide(color: colors.outlineVariant),
              ),
              clipBehavior: Clip.antiAlias,
              child: Padding(
                padding: const EdgeInsets.all(6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    for (var i = 0; i < labels.length; i++)
                      Expanded(
                        flex: selected == i ? 2 : 1,
                        child: Semantics(
                          label: labels[i],
                          button: true,
                          selected: selected == i,
                          onTap: () => onSelect(i),
                          excludeSemantics: true,
                          child: Tooltip(
                            message: labels[i],
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 2,
                              ),
                              child: AnimatedContainer(
                                duration: reducedMotion
                                    ? Duration.zero
                                    : const Duration(milliseconds: 220),
                                curve: Curves.easeOutCubic,
                                decoration: BoxDecoration(
                                  color: selected == i
                                      ? colors.primaryContainer
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: InkWell(
                                  borderRadius: BorderRadius.circular(24),
                                  onTap: () => onSelect(i),
                                  child: ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      minHeight: 52,
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 10,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            icons[i],
                                            size: 24,
                                            color: selected == i
                                                ? colors.onPrimaryContainer
                                                : colors.onSurfaceVariant,
                                          ),
                                          if (selected == i) ...[
                                            const SizedBox(width: 8),
                                            Flexible(
                                              child: Text(
                                                labels[i],
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .labelMedium
                                                    ?.copyWith(
                                                      color: colors
                                                          .onPrimaryContainer,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
