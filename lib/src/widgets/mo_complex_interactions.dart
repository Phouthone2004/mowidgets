import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../foundation/mo_theme.dart';

class MoSlidableTile extends StatelessWidget {
  final Widget child;
  final VoidCallback? onDelete;
  final VoidCallback? onEdit;
  final String deleteLabel;
  final String editLabel;

  const MoSlidableTile({
    super.key,
    required this.child,
    this.onDelete,
    this.onEdit,
    this.deleteLabel = 'Delete',
    this.editLabel = 'Edit',
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Slidable(
      endActionPane: ActionPane(
        motion: const ScrollMotion(),
        extentRatio: (onDelete != null && onEdit != null) ? 0.5 : 0.25,
        children: [
          if (onEdit != null)
            SlidableAction(
              onPressed: (_) => onEdit!(),
              backgroundColor: theme.background,
              foregroundColor: theme.textPrimary,
              icon: Icons.edit,
              label: editLabel,
              borderRadius: BorderRadius.circular(16),
            ),
          if (onDelete != null)
            SlidableAction(
              onPressed: (_) => onDelete!(),
              backgroundColor: theme.expenseBackground,
              foregroundColor: theme.expense,
              icon: Icons.delete,
              label: deleteLabel,
              borderRadius: BorderRadius.circular(16),
            ),
        ],
      ),
      child: child,
    );
  }
}

class MoStepper extends StatelessWidget {
  final List<String> steps;
  final int currentStep;

  const MoStepper({super.key, required this.steps, required this.currentStep});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Row(
      children: List.generate(steps.length * 2 - 1, (index) {
        if (index.isOdd) {
          // Line connector
          final stepIndex = index ~/ 2;
          final isCompleted = stepIndex < currentStep;
          return Expanded(
            child: Container(
              height: 2,
              color: isCompleted ? theme.green : theme.cardLighter,
            ),
          );
        } else {
          // Circle dot
          final stepIndex = index ~/ 2;
          final isCompleted = stepIndex < currentStep;
          final isCurrent = stepIndex == currentStep;

          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCompleted || isCurrent
                      ? theme.green
                      : theme.cardLighter,
                  border: isCurrent
                      ? Border.all(color: theme.background, width: 2)
                      : null,
                ),
                child: isCompleted
                    ? Icon(Icons.check, size: 16, color: theme.onAccent)
                    : null,
              ),
              const SizedBox(height: 4),
              Text(
                steps[stepIndex],
                style: TextStyle(
                  fontSize: 10,
                  color: isCompleted || isCurrent
                      ? theme.textPrimary
                      : theme.textSecondary,
                  fontWeight: isCurrent ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          );
        }
      }),
    );
  }
}
