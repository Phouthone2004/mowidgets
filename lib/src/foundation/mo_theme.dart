import 'package:flutter/material.dart';

class MoTheme {
  static ThemeData lightTheme() {
    return _buildTheme(MoThemeColors.light(), Brightness.light);
  }

  static ThemeData darkTheme() {
    return _buildTheme(MoThemeColors.dark(), Brightness.dark);
  }

  static ThemeData _buildTheme(MoThemeColors colors, Brightness brightness) {
    final scheme = ColorScheme.fromSeed(
      seedColor: colors.green,
      brightness: brightness,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: colors.background,
      cardColor: colors.card,
      dividerColor: colors.divider,
      shadowColor: colors.shadow,
      colorScheme: scheme.copyWith(
        primary: colors.green,
        onPrimary: colors.onAccent,
        secondary: colors.info,
        surface: colors.background,
        surfaceContainerHighest: colors.cardLighter,
        onSurface: colors.textPrimary,
        outline: colors.subtleBorder.top.color,
        error: colors.expense,
        onError: colors.onSolid,
      ),
      extensions: <ThemeExtension<dynamic>>[colors],
      appBarTheme: AppBarTheme(
        backgroundColor: colors.background,
        foregroundColor: colors.textPrimary,
        elevation: 0,
        centerTitle: false,
      ),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: colors.green,
        selectionColor: colors.greenBackground,
        selectionHandleColor: colors.green,
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: colors.card,
        surfaceTintColor: colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: colors.card,
        surfaceTintColor: colors.transparent,
      ),
      popupMenuTheme: PopupMenuThemeData(
        color: colors.card,
        surfaceTintColor: colors.transparent,
        textStyle: TextStyle(color: colors.textPrimary),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: colors.subtleBorder.top,
        ),
      ),
      dividerTheme: DividerThemeData(
        color: colors.divider,
        thickness: 1,
        space: 1,
      ),
      iconTheme: IconThemeData(color: colors.textPrimary),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.card,
        contentTextStyle: TextStyle(color: colors.textPrimary),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

class MoThemeColors extends ThemeExtension<MoThemeColors> {
  final Color background;
  final Color card;
  final Color cardLighter;
  final Color textPrimary;
  final Color textSecondary;
  final Color green;
  final Color greenBackground;
  final Color income;
  final Color incomeBackground;
  final Color expense;
  final Color expenseBackground;
  final Color warning;
  final Color warningBackground;
  final Color info;
  final Color infoBackground;
  final Color purple;
  final Color purpleBackground;
  final Color iconBackground;
  final Color divider;
  final Color gridLine;
  final Color shadow;
  final Color barrier;
  final Color transparent;
  final Color onAccent;
  final Color onSolid;
  final Color primaryButtonBackground;
  final Color primaryButtonForeground;
  final List<Color> chartPalette;
  final Border subtleBorder;

  MoThemeColors({
    required this.background,
    required this.card,
    required this.cardLighter,
    required this.textPrimary,
    required this.textSecondary,
    required this.green,
    required this.greenBackground,
    required this.income,
    required this.incomeBackground,
    required this.expense,
    required this.expenseBackground,
    required this.warning,
    required this.warningBackground,
    required this.info,
    required this.infoBackground,
    required this.purple,
    required this.purpleBackground,
    required this.iconBackground,
    required this.divider,
    required this.gridLine,
    required this.shadow,
    required this.barrier,
    required this.transparent,
    required this.onAccent,
    required this.onSolid,
    required this.primaryButtonBackground,
    required this.primaryButtonForeground,
    required List<Color> chartPalette,
    required this.subtleBorder,
  }) : chartPalette = List.unmodifiable(chartPalette);

  factory MoThemeColors.dark() {
    return MoThemeColors(
      background: const Color(0xFF101010),
      card: const Color(0xFF1C1C1E),
      cardLighter: const Color(0xFF28282A),
      textPrimary: const Color(0xFFFFFFFF),
      textSecondary: const Color(0xFF8E8E93),
      green: const Color(0xFF00C48C),
      greenBackground: const Color(0xFF103328),
      income: const Color(0xFF00C48C),
      incomeBackground: const Color(0xFF103328),
      expense: const Color(0xFFFF5E7E),
      expenseBackground: const Color(0xFF331A1D),
      warning: const Color(0xFFFF9F43),
      warningBackground: const Color(0xFF332B1A),
      info: const Color(0xFF4B7BEC),
      infoBackground: const Color(0xFF17233A),
      purple: const Color(0xFF8854D0),
      purpleBackground: const Color(0xFF281B3F),
      iconBackground: const Color(0xFF28282A),
      divider: const Color(0x1FFFFFFF),
      gridLine: const Color(0x14FFFFFF),
      shadow: const Color(0x66000000),
      barrier: const Color(0x99000000),
      transparent: const Color(0x00000000),
      onAccent: const Color(0xFF101010),
      onSolid: const Color(0xFFFFFFFF),
      primaryButtonBackground: const Color(0xFFFFFFFF),
      primaryButtonForeground: const Color(0xFF101010),
      chartPalette: const [
        Color(0xFF00C48C),
        Color(0xFF4B7BEC),
        Color(0xFFFF9F43),
        Color(0xFFFF5E7E),
        Color(0xFF8854D0),
        Color(0xFF20BF6B),
        Color(0xFF45AAF2),
      ],
      subtleBorder: Border.all(color: const Color(0x14FFFFFF), width: 1),
    );
  }

  factory MoThemeColors.light() {
    return MoThemeColors(
      background: const Color(0xFFFFFFFF),
      card: const Color(0xFFFFFFFF),
      cardLighter: const Color(0xFFF7F8FA),
      textPrimary: const Color(0xFF111827),
      textSecondary: const Color(0xFF667085),
      green: const Color(0xFF00A876),
      greenBackground: const Color(0xFFE8F8F1),
      income: const Color(0xFF00A876),
      incomeBackground: const Color(0xFFE8F8F1),
      expense: const Color(0xFFE94B6A),
      expenseBackground: const Color(0xFFFFEEF2),
      warning: const Color(0xFFD87500),
      warningBackground: const Color(0xFFFFF4E5),
      info: const Color(0xFF3867D6),
      infoBackground: const Color(0xFFEEF4FF),
      purple: const Color(0xFF7048C9),
      purpleBackground: const Color(0xFFF3EEFF),
      iconBackground: const Color(0xFFF3F5F7),
      divider: const Color(0xFFE4E7EC),
      gridLine: const Color(0xFFE7EAF0),
      shadow: const Color(0x1A101828),
      barrier: const Color(0x66000000),
      transparent: const Color(0x00000000),
      onAccent: const Color(0xFF07130F),
      onSolid: const Color(0xFFFFFFFF),
      primaryButtonBackground: const Color(0xFF111827),
      primaryButtonForeground: const Color(0xFFFFFFFF),
      chartPalette: const [
        Color(0xFF00A876),
        Color(0xFF3867D6),
        Color(0xFFD87500),
        Color(0xFFE94B6A),
        Color(0xFF7048C9),
        Color(0xFF238B5E),
        Color(0xFF198FC8),
      ],
      subtleBorder: Border.all(color: const Color(0xFFE4E7EC), width: 1),
    );
  }

  @override
  ThemeExtension<MoThemeColors> copyWith({
    Color? background,
    Color? card,
    Color? cardLighter,
    Color? textPrimary,
    Color? textSecondary,
    Color? green,
    Color? greenBackground,
    Color? income,
    Color? incomeBackground,
    Color? expense,
    Color? expenseBackground,
    Color? warning,
    Color? warningBackground,
    Color? info,
    Color? infoBackground,
    Color? purple,
    Color? purpleBackground,
    Color? iconBackground,
    Color? divider,
    Color? gridLine,
    Color? shadow,
    Color? barrier,
    Color? transparent,
    Color? onAccent,
    Color? onSolid,
    Color? primaryButtonBackground,
    Color? primaryButtonForeground,
    List<Color>? chartPalette,
    Border? subtleBorder,
  }) {
    return MoThemeColors(
      background: background ?? this.background,
      card: card ?? this.card,
      cardLighter: cardLighter ?? this.cardLighter,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      green: green ?? this.green,
      greenBackground: greenBackground ?? this.greenBackground,
      income: income ?? this.income,
      incomeBackground: incomeBackground ?? this.incomeBackground,
      expense: expense ?? this.expense,
      expenseBackground: expenseBackground ?? this.expenseBackground,
      warning: warning ?? this.warning,
      warningBackground: warningBackground ?? this.warningBackground,
      info: info ?? this.info,
      infoBackground: infoBackground ?? this.infoBackground,
      purple: purple ?? this.purple,
      purpleBackground: purpleBackground ?? this.purpleBackground,
      iconBackground: iconBackground ?? this.iconBackground,
      divider: divider ?? this.divider,
      gridLine: gridLine ?? this.gridLine,
      shadow: shadow ?? this.shadow,
      barrier: barrier ?? this.barrier,
      transparent: transparent ?? this.transparent,
      onAccent: onAccent ?? this.onAccent,
      onSolid: onSolid ?? this.onSolid,
      primaryButtonBackground:
          primaryButtonBackground ?? this.primaryButtonBackground,
      primaryButtonForeground:
          primaryButtonForeground ?? this.primaryButtonForeground,
      chartPalette: chartPalette ?? this.chartPalette,
      subtleBorder: subtleBorder ?? this.subtleBorder,
    );
  }

  @override
  ThemeExtension<MoThemeColors> lerp(
    ThemeExtension<MoThemeColors>? other,
    double t,
  ) {
    if (other is! MoThemeColors) {
      return this;
    }
    return MoThemeColors(
      background: Color.lerp(background, other.background, t)!,
      card: Color.lerp(card, other.card, t)!,
      cardLighter: Color.lerp(cardLighter, other.cardLighter, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      green: Color.lerp(green, other.green, t)!,
      greenBackground: Color.lerp(greenBackground, other.greenBackground, t)!,
      income: Color.lerp(income, other.income, t)!,
      incomeBackground: Color.lerp(
        incomeBackground,
        other.incomeBackground,
        t,
      )!,
      expense: Color.lerp(expense, other.expense, t)!,
      expenseBackground: Color.lerp(
        expenseBackground,
        other.expenseBackground,
        t,
      )!,
      warning: Color.lerp(warning, other.warning, t)!,
      warningBackground: Color.lerp(
        warningBackground,
        other.warningBackground,
        t,
      )!,
      info: Color.lerp(info, other.info, t)!,
      infoBackground: Color.lerp(infoBackground, other.infoBackground, t)!,
      purple: Color.lerp(purple, other.purple, t)!,
      purpleBackground: Color.lerp(
        purpleBackground,
        other.purpleBackground,
        t,
      )!,
      iconBackground: Color.lerp(iconBackground, other.iconBackground, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      gridLine: Color.lerp(gridLine, other.gridLine, t)!,
      shadow: Color.lerp(shadow, other.shadow, t)!,
      barrier: Color.lerp(barrier, other.barrier, t)!,
      transparent: Color.lerp(transparent, other.transparent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      onSolid: Color.lerp(onSolid, other.onSolid, t)!,
      primaryButtonBackground: Color.lerp(
        primaryButtonBackground,
        other.primaryButtonBackground,
        t,
      )!,
      primaryButtonForeground: Color.lerp(
        primaryButtonForeground,
        other.primaryButtonForeground,
        t,
      )!,
      chartPalette: _lerpPalette(chartPalette, other.chartPalette, t),
      subtleBorder: Border.lerp(subtleBorder, other.subtleBorder, t)!,
    );
  }

  static List<Color> _lerpPalette(List<Color> a, List<Color> b, double t) {
    final length = a.length > b.length ? a.length : b.length;

    return [
      for (var index = 0; index < length; index++)
        Color.lerp(a[index % a.length], b[index % b.length], t)!,
    ];
  }
}
