import 'package:flutter/material.dart';
import '../foundation/mo_theme.dart';

class MoDrawer extends StatelessWidget {
  const MoDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<MoThemeColors>()!;

    return Drawer(
      backgroundColor: theme.background,
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 32),
            // Profile section
            Row(
              children: [
                const SizedBox(width: 24),
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: theme.cardLighter,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.person_outline,
                    color: theme.textPrimary,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Kimberly Doe",
                      style: TextStyle(
                        color: theme.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "kim@example.com",
                      style: TextStyle(
                        color: theme.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 40),
            // Menu Items
            _buildDrawerItem(
              context,
              theme,
              Icons.account_balance_wallet,
              "My Accounts",
              true,
            ),
            _buildDrawerItem(
              context,
              theme,
              Icons.pie_chart,
              "Statistics",
              false,
            ),
            _buildDrawerItem(
              context,
              theme,
              Icons.notifications_none,
              "Notifications",
              false,
            ),
            _buildDrawerItem(context, theme, Icons.security, "Security", false),
            _buildDrawerItem(
              context,
              theme,
              Icons.help_outline,
              "Help & Support",
              false,
            ),
            const Spacer(),
            _buildDrawerItem(
              context,
              theme,
              Icons.logout,
              "Log Out",
              false,
              color: theme.expense,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context,
    MoThemeColors theme,
    IconData icon,
    String title,
    bool isActive, {
    Color? color,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: isActive ? theme.greenBackground : Colors.transparent,
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isActive ? theme.green : (color ?? theme.textPrimary),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: isActive ? theme.green : (color ?? theme.textPrimary),
            fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
          ),
        ),
        onTap: () {},
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}
