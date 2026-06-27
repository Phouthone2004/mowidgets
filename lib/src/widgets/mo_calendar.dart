import 'package:flutter/material.dart';
import '../foundation/mo_theme.dart';

class MoCalendar {
  static Future<DateTime?> showDatePickerDialog(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        final baseTheme = Theme.of(context);

        return Theme(
          data: baseTheme.copyWith(
            colorScheme: baseTheme.colorScheme.copyWith(
              primary: theme.green,
              onPrimary: theme.onAccent,
              surface: theme.card,
              onSurface: theme.textPrimary,
            ),
            datePickerTheme: DatePickerThemeData(
              backgroundColor: theme.card,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: theme.subtleBorder.bottom,
              ),
              headerBackgroundColor: theme.cardLighter,
              headerForegroundColor: theme.textPrimary,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: theme.green),
            ),
          ),
          child: child!,
        );
      },
    );
  }
}
