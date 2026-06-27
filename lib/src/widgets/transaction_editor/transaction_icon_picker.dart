part of '../mo_transaction_editor.dart';

class _IconPickerSheet extends StatelessWidget {
  final String title;
  final String kind;
  final String selectedIconKey;
  final List<MoTransactionIconOption> options;

  const _IconPickerSheet({
    required this.title,
    required this.kind,
    required this.selectedIconKey,
    required this.options,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final accent = _accentForKind(theme, kind);
    final sections = _groupIconOptions(options);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Icon(Icons.apps_rounded, color: accent, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: theme.textPrimary,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, constraints) {
            const columns = 4;
            const spacing = 8.0;
            const rowSpacing = 10.0;
            final width = constraints.maxWidth;
            final aspectRatio = width < 420 ? 0.68 : 1.02;
            final tileWidth = (width - (spacing * (columns - 1))) / columns;
            final tileHeight = tileWidth / aspectRatio;

            return Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (
                  var sectionIndex = 0;
                  sectionIndex < sections.length;
                  sectionIndex += 1
                ) ...[
                  _IconPickerSectionHeader(
                    icon: sections[sectionIndex].icon,
                    label: sections[sectionIndex].label,
                    topSpacing: sectionIndex == 0 ? 0 : 12,
                  ),
                  for (
                    var optionIndex = 0;
                    optionIndex < sections[sectionIndex].options.length;
                    optionIndex += columns
                  )
                    _IconPickerOptionRow(
                      options: sections[sectionIndex].options.sublist(
                        optionIndex,
                        math.min(
                          optionIndex + columns,
                          sections[sectionIndex].options.length,
                        ),
                      ),
                      columns: columns,
                      tileWidth: tileWidth,
                      tileHeight: tileHeight,
                      spacing: spacing,
                      bottomSpacing: rowSpacing,
                      kind: kind,
                      selectedIconKey: selectedIconKey,
                    ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }
}

class _IconPickerOptionSection {
  final String key;
  final String label;
  final IconData icon;
  final List<MoTransactionIconOption> options;

  _IconPickerOptionSection({
    required this.key,
    required this.label,
    required this.icon,
  }) : options = [];
}

List<_IconPickerOptionSection> _groupIconOptions(
  List<MoTransactionIconOption> options,
) {
  final sections = <_IconPickerOptionSection>[];
  final sectionIndexes = <String, int>{};

  for (final option in options) {
    final key = option.groupKey ?? '_default';
    final index = sectionIndexes.putIfAbsent(key, () {
      sections.add(
        _IconPickerOptionSection(
          key: key,
          label: option.groupLabel ?? 'General',
          icon: option.groupIcon ?? Icons.apps_rounded,
        ),
      );
      return sections.length - 1;
    });

    sections[index].options.add(option);
  }

  return sections;
}

class _IconPickerSectionHeader extends StatelessWidget {
  final IconData icon;
  final String label;
  final double topSpacing;

  const _IconPickerSectionHeader({
    required this.icon,
    required this.label,
    required this.topSpacing,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Padding(
      padding: EdgeInsets.only(top: topSpacing, bottom: 8),
      child: Row(
        children: [
          Icon(icon, color: theme.textSecondary, size: 18),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: theme.textSecondary,
                fontSize: 13,
                fontWeight: FontWeight.w900,
                height: 1.35,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _IconPickerOptionRow extends StatelessWidget {
  final List<MoTransactionIconOption> options;
  final int columns;
  final double tileWidth;
  final double tileHeight;
  final double spacing;
  final double bottomSpacing;
  final String kind;
  final String selectedIconKey;

  const _IconPickerOptionRow({
    required this.options,
    required this.columns,
    required this.tileWidth,
    required this.tileHeight,
    required this.spacing,
    required this.bottomSpacing,
    required this.kind,
    required this.selectedIconKey,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: bottomSpacing),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (
            var columnIndex = 0;
            columnIndex < columns;
            columnIndex += 1
          ) ...[
            if (columnIndex > 0) SizedBox(width: spacing),
            _buildTile(context, columnIndex),
          ],
        ],
      ),
    );
  }

  Widget _buildTile(BuildContext context, int columnIndex) {
    if (columnIndex >= options.length) {
      return SizedBox(width: tileWidth, height: tileHeight);
    }

    final option = options[columnIndex];
    return SizedBox(
      width: tileWidth,
      height: tileHeight,
      child: _IconPickerTile(
        option: option,
        kind: kind,
        selected: option.iconKey == selectedIconKey,
        onTap: () => Navigator.of(context).pop(option.iconKey),
      ),
    );
  }
}

class _IconPickerTile extends StatelessWidget {
  final MoTransactionIconOption option;
  final String kind;
  final bool selected;
  final VoidCallback onTap;

  const _IconPickerTile({
    required this.option,
    required this.kind,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    final accent = _accentForKind(theme, kind);
    final accentBackground = _accentBackgroundForKind(theme, kind);
    final iconColor = selected ? accent : theme.textSecondary;
    final iconBackground = selected ? accentBackground : theme.iconBackground;

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: iconBackground,
                  shape: BoxShape.circle,
                ),
                child: Icon(option.icon, color: iconColor, size: 30),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Center(
                  child: Text(
                    option.label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    textHeightBehavior: const TextHeightBehavior(
                      applyHeightToFirstAscent: true,
                      applyHeightToLastDescent: true,
                    ),
                    style: TextStyle(
                      color: selected ? accent : theme.textPrimary,
                      fontSize: 12,
                      height: 1.34,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
