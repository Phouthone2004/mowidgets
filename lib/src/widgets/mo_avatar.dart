import 'package:flutter/material.dart';
import '../foundation/mo_theme.dart';

class MoAvatar extends StatelessWidget {
  final String? imageUrl;
  final double size;
  final VoidCallback? onTap;

  const MoAvatar({super.key, this.imageUrl, this.size = 48.0, this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: theme.cardLighter,
          border: Border.all(color: theme.subtleBorder.top.color, width: 1),
          image: imageUrl != null
              ? DecorationImage(
                  image: NetworkImage(imageUrl!),
                  fit: BoxFit.cover,
                )
              : null,
        ),
        child: imageUrl == null
            ? Icon(Icons.person, color: theme.textSecondary, size: size * 0.5)
            : null,
      ),
    );
  }
}
