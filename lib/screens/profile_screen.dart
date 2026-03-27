import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';
import '../widgets/unified_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: const UnifiedAppBar(title: 'My Account'),
      body: CustomScrollView(
        slivers: [
          // Profile Section
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Column(
                children: [
                  // Avatar
                  Container(
                    width: 96,
                    height: 96,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.surfaceContainerHighest,
                      border: Border.all(color: AppColors.surface, width: 4),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 32,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Image.network(
                        'https://lh3.googleusercontent.com/aida-public/AB6AXuBI3MkEPmuXOb3RgqCO_KesPseOmJd1CPRv8LJk8lruMFLTyGka9HgQk907-wWvag7JjrWAWdH_-xPN8-f7a3hneLV42r5WNCqHkKXAyuYgpEvD62K_01D_kyEyKzrR49OLq9wrDtI6hhxU6iQ8UuOislrHkB-PF-Xyat8DNRCcIRu0K4XygpqOUMSGJd8Exu2xQYXDzDek_56zLMHYsIUzxDMmWLcBRYxjt_8VA-G43LRPvLm9bX1YXtzIGub5o5o2YKe28kw3zJSP',
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => const Icon(
                          Icons.person,
                          size: 48,
                          color: AppColors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Julian Delacroix',
                    style: GoogleFonts.notoSerif(
                      fontSize: 28,
                      fontStyle: FontStyle.italic,
                      color: AppColors.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.sageGreen,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'CULTURE MEMBER',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.8,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Settings Groups
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  // Group 1: Orders
                  _SettingsGroup(items: [
                    _SettingsItem(
                      icon: Icons.receipt_long,
                      label: 'My Orders',
                      onTap: () {},
                    ),
                    _SettingsItem(
                      icon: Icons.local_shipping,
                      label: 'Track Order',
                      onTap: () => Navigator.pushNamed(context, '/order-tracking'),
                    ),
                  ]),
                  const SizedBox(height: 24),
                  // Group 2: Payment
                  _SettingsGroup(items: [
                    _SettingsItem(
                      icon: Icons.credit_card,
                      label: 'Payment Methods',
                      onTap: () {},
                    ),
                    _SettingsItem(
                      icon: Icons.card_giftcard,
                      label: 'Gift Cards',
                      onTap: () {},
                    ),
                  ]),
                  const SizedBox(height: 24),
                  // Group 3: Account
                  _SettingsGroup(items: [
                    _SettingsItem(
                      icon: Icons.location_on,
                      label: 'Saved Addresses',
                      onTap: () {},
                    ),
                    _SettingsItem(
                      icon: Icons.notifications_active,
                      label: 'Notifications',
                      onTap: () {},
                    ),
                    _SettingsItem(
                      icon: Icons.language,
                      label: 'Language',
                      onTap: () {},
                    ),
                  ]),
                  const SizedBox(height: 24),
                  // Group 4: Brand
                  _SettingsGroup(items: [
                    _SettingsItem(
                      icon: Icons.eco,
                      label: 'Fairtrade Story',
                      onTap: () {},
                      iconColor: AppColors.accent,
                    ),
                    _SettingsItem(
                      icon: Icons.article,
                      label: 'Journal & Blog',
                      onTap: () {},
                    ),
                  ]),
                  const SizedBox(height: 24),
                  // Group 5: Support
                  _SettingsGroup(items: [
                    _SettingsItem(
                      icon: Icons.help_outline,
                      label: 'Help & Support',
                      onTap: () {},
                    ),
                  ]),
                  const SizedBox(height: 24),
                  // Logout
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/sign-in');
                    },
                    child: Text(
                      'Log Out',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.accent,
                      ),
                    ),
                  ),
                  const SizedBox(height: 100),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsGroup extends StatelessWidget {
  final List<_SettingsItem> items;

  const _SettingsGroup({required this.items});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.outlineVariant.withValues(alpha: 0.15),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.02),
            blurRadius: 24,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            items[i],
            if (i < items.length - 1)
              Divider(
                height: 1,
                indent: 72,
                color: AppColors.outlineVariant.withValues(alpha: 0.15),
              ),
          ],
        ],
      ),
    );
  }
}

class _SettingsItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color? iconColor;

  const _SettingsItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon,
                  color: iconColor ?? AppColors.onSurfaceVariant),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: AppColors.primary,
                ),
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.onSurfaceVariant),
          ],
        ),
      ),
    );
  }
}
