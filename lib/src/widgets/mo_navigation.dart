import 'package:flutter/material.dart';
import '../foundation/mo_theme.dart';
import 'mo_animations.dart';

class MoBottomNavigationBarItem {
  final IconData icon;
  final String label;

  MoBottomNavigationBarItem({required this.icon, required this.label});
}

class MoBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;
  final List<MoBottomNavigationBarItem> items;

  const MoBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(maxWidth: 420),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: theme.card,
          borderRadius: BorderRadius.circular(36),
          border: theme.subtleBorder,
          boxShadow: [
            BoxShadow(
              color: theme.shadow.withValues(alpha: 0.20),
              blurRadius: 22,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final selectedIndex =
                currentIndex >= 0 && currentIndex < items.length
                ? currentIndex
                : -1;
            final itemWidth = constraints.maxWidth / items.length;

            return Stack(
              children: [
                if (selectedIndex != -1)
                  AnimatedPositioned(
                    duration: const Duration(milliseconds: 260),
                    curve: Curves.easeOutCubic,
                    left: itemWidth * selectedIndex,
                    top: 0,
                    bottom: 0,
                    width: itemWidth,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: theme.greenBackground.withValues(alpha: 0.94),
                          borderRadius: BorderRadius.circular(28),
                        ),
                      ),
                    ),
                  ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(items.length, (index) {
                    final isSelected = index == currentIndex;
                    final item = items[index];

                    return Expanded(
                      child: Tooltip(
                        message: item.label,
                        child: GestureDetector(
                          onTap: () => onTap(index),
                          behavior: HitTestBehavior.opaque,
                          child: MoBouncer(
                            scaleFactor: 0.94,
                            child: Container(
                              margin: const EdgeInsets.symmetric(horizontal: 2),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 8,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  TweenAnimationBuilder<Color?>(
                                    tween: ColorTween(
                                      end: isSelected
                                          ? theme.green
                                          : theme.textSecondary,
                                    ),
                                    duration: const Duration(milliseconds: 180),
                                    curve: Curves.easeOutCubic,
                                    builder: (context, color, child) {
                                      return Icon(
                                        item.icon,
                                        size: 21,
                                        color: color,
                                      );
                                    },
                                  ),
                                  const SizedBox(height: 3),
                                  AnimatedDefaultTextStyle(
                                    duration: const Duration(milliseconds: 180),
                                    curve: Curves.easeOutCubic,
                                    style: TextStyle(
                                      color: isSelected
                                          ? theme.green
                                          : theme.textSecondary,
                                      fontSize: 11,
                                      fontWeight: FontWeight.w800,
                                    ),
                                    child: Text(
                                      item.label,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class MoHomeShell extends StatefulWidget {
  final int currentIndex;
  final ValueChanged<int> onDestinationSelected;
  final List<MoBottomNavigationBarItem> destinations;
  final Widget body;
  final Widget? drawer;
  final Widget? leading;
  final Widget? titleContent;
  final Widget? secondaryContent;
  final List<Widget> actions;
  final double maxContentWidth;

  const MoHomeShell({
    super.key,
    required this.currentIndex,
    required this.onDestinationSelected,
    required this.destinations,
    required this.body,
    this.drawer,
    this.leading,
    this.titleContent,
    this.secondaryContent,
    this.actions = const [],
    this.maxContentWidth = 920,
  });

  @override
  State<MoHomeShell> createState() => _MoHomeShellState();
}

class _MoHomeShellState extends State<MoHomeShell> {
  int _transitionDirection = 1;

  @override
  void didUpdateWidget(covariant MoHomeShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentIndex == widget.currentIndex) {
      return;
    }

    _transitionDirection = widget.currentIndex >= oldWidget.currentIndex
        ? 1
        : -1;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Scaffold(
      backgroundColor: theme.background,
      resizeToAvoidBottomInset: false,
      drawer: widget.drawer,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: widget.maxContentWidth),
            child: Stack(
              children: [
                Column(
                  children: [
                    _MoHomeTopBar(
                      leading: widget.leading,
                      titleContent: widget.titleContent,
                      actions: widget.actions,
                    ),
                    AnimatedSize(
                      duration: const Duration(milliseconds: 180),
                      curve: Curves.easeOutCubic,
                      alignment: Alignment.topCenter,
                      child: widget.secondaryContent == null
                          ? const SizedBox.shrink()
                          : Padding(
                              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                              child: widget.secondaryContent!,
                            ),
                    ),
                    Expanded(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 360),
                        reverseDuration: const Duration(milliseconds: 280),
                        switchInCurve: Curves.easeOutQuart,
                        switchOutCurve: Curves.easeInCubic,
                        transitionBuilder: _bodyTransition,
                        child: KeyedSubtree(
                          key: ValueKey<int>(widget.currentIndex),
                          child: widget.body,
                        ),
                      ),
                    ),
                  ],
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 12,
                  child: SafeArea(
                    top: false,
                    child: MoBottomNavigationBar(
                      currentIndex: widget.currentIndex,
                      onTap: widget.onDestinationSelected,
                      items: widget.destinations,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _bodyTransition(Widget child, Animation<double> animation) {
    final curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeOutCubic,
      reverseCurve: Curves.easeInCubic,
    );

    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: Offset(0.085 * _transitionDirection, 0),
          end: Offset.zero,
        ).animate(curved),
        child: child,
      ),
    );
  }
}

class _MoHomeTopBar extends StatelessWidget {
  final Widget? leading;
  final Widget? titleContent;
  final List<Widget> actions;

  const _MoHomeTopBar({
    required this.leading,
    required this.titleContent,
    required this.actions,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: SizedBox(
        height: 64,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: [
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child:
                      leading ??
                      titleContent ??
                      Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: theme.greenBackground,
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: theme.green.withValues(alpha: 0.2),
                            width: 1,
                          ),
                        ),
                        child: Icon(
                          Icons.auto_awesome_rounded,
                          color: theme.green,
                          size: 20,
                        ),
                      ),
                ),
              ),
              if (actions.isNotEmpty)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: actions,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
