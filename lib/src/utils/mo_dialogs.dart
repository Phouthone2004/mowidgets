import 'package:flutter/material.dart';

import '../foundation/mo_theme.dart';
import '../widgets/mo_animations.dart';
import '../widgets/mo_ringing_icon.dart';
import '../widgets/mo_sheet_handle.dart';

class MoDialogs {
  static Future<T?> showAnimatedDialog<T>(
    BuildContext context, {
    required WidgetBuilder builder,
    bool barrierDismissible = true,
    String? barrierLabel,
    bool useUnfoldAnimation = true,
    Duration? transitionDuration,
  }) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierLabel:
          barrierLabel ??
          MaterialLocalizations.of(context).modalBarrierDismissLabel,
      barrierColor: theme.barrier,
      transitionDuration:
          transitionDuration ??
          Duration(milliseconds: useUnfoldAnimation ? 600 : 300),
      pageBuilder: (dialogContext, animation, secondaryAnimation) {
        return Builder(builder: builder);
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) {
        if (useUnfoldAnimation) {
          final unfoldAnimation = CurvedAnimation(
            parent: animation,
            curve: const Interval(0, 0.62, curve: Curves.easeOutCubic),
          );
          final fadeAnimation = CurvedAnimation(
            parent: animation,
            curve: const Interval(0.45, 1, curve: Curves.easeIn),
          );

          return SizeTransition(
            sizeFactor: unfoldAnimation,
            axisAlignment: 0,
            child: FadeTransition(opacity: fadeAnimation, child: child),
          );
        }

        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutBack,
          reverseCurve: Curves.easeInCubic,
        );

        return Transform.scale(
          scale: curved.value,
          child: FadeTransition(opacity: animation, child: child),
        );
      },
    );
  }

  /// Shows a custom styled Dialog matching the app's theme.
  static Future<void> showCustomDialog(
    BuildContext context, {
    required String title,
    required String message,
    required String primaryButtonText,
    required VoidCallback onPrimaryPressed,
    String? secondaryButtonText,
    VoidCallback? onSecondaryPressed,
    bool useUnfoldAnimation = false,
    IconData? headerIcon = Icons.info_outline,
    bool animateIcon = false,
  }) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return showAnimatedDialog<void>(
      context,
      useUnfoldAnimation: useUnfoldAnimation,
      builder: (dialogContext) {
        return Dialog(
          backgroundColor: Colors.transparent,
          insetPadding: const EdgeInsets.symmetric(horizontal: 24),
          child: Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: theme.card,
              borderRadius: BorderRadius.circular(32),
              border: theme.subtleBorder,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (headerIcon != null) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: theme.cardLighter,
                      shape: BoxShape.circle,
                    ),
                    child: animateIcon
                        ? MoRingingIcon(
                            icon: headerIcon,
                            color: theme.green,
                            size: 32,
                          )
                        : Icon(headerIcon, color: theme.green, size: 32),
                  ),
                  const SizedBox(height: 24),
                ],
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: theme.textPrimary,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  message,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: theme.textSecondary,
                    fontSize: 14,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 32),
                Row(
                  children: [
                    if (secondaryButtonText != null) ...[
                      Expanded(
                        child: MoBouncer(
                          child: TextButton(
                            onPressed: () {
                              Navigator.pop(dialogContext);
                              onSecondaryPressed?.call();
                            },
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: Text(
                              secondaryButtonText,
                              style: TextStyle(
                                color: theme.textPrimary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    Expanded(
                      child: MoBouncer(
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.pop(dialogContext);
                            onPrimaryPressed();
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: theme.green,
                            foregroundColor: theme.onAccent,
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(
                            primaryButtonText,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  /// Shows a custom styled Bottom Sheet matching the app's theme.
  static Future<void> showCustomBottomSheet(
    BuildContext context, {
    required Widget child,
  }) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          decoration: BoxDecoration(
            color: theme.background,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
            border: Border(top: theme.subtleBorder.bottom),
          ),
          child: SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const SizedBox(height: 12),
                const MoSheetDragHandle(),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  child: child,
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        );
      },
    );
  }
}
