import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_dimensions.dart';
import '../../../../core/theme/bloc/theme_bloc.dart';
import '../../../../core/theme/bloc/theme_event.dart';
import '../../../../core/theme/bloc/theme_state.dart';
import '../../../../core/widgets/app_avatar.dart';
import '../../../../core/widgets/app_card.dart';
import '../../../../core/widgets/app_text.dart';
import '../../../../core/widgets/secondary_button.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void _showThemeSelector(BuildContext context, ThemeMode currentMode) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.radiusLarge),
        ),
      ),
      builder: (sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(AppDimensions.md),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppText(
                  'Select Theme Mode',
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: AppDimensions.md),
                ListTile(
                  leading: const Icon(Icons.wb_sunny_outlined),
                  title: const AppText(
                    'Light Mode',
                    fontWeight: FontWeight.w600,
                  ),
                  trailing: currentMode == ThemeMode.light
                      ? const Icon(Icons.check, color: AppColors.primaryLight)
                      : null,
                  onTap: () {
                    context.read<ThemeBloc>().add(
                      const ThemeChangedEvent(ThemeMode.light),
                    );
                    Navigator.pop(sheetContext);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.nightlight_round_outlined),
                  title: const AppText(
                    'Dark Mode',
                    fontWeight: FontWeight.w600,
                  ),
                  trailing: currentMode == ThemeMode.dark
                      ? const Icon(Icons.check, color: AppColors.primaryLight)
                      : null,
                  onTap: () {
                    context.read<ThemeBloc>().add(
                      const ThemeChangedEvent(ThemeMode.dark),
                    );
                    Navigator.pop(sheetContext);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.brightness_auto_outlined),
                  title: const AppText(
                    'System Default',
                    fontWeight: FontWeight.w600,
                  ),
                  trailing: currentMode == ThemeMode.system
                      ? const Icon(Icons.check, color: AppColors.primaryLight)
                      : null,
                  onTap: () {
                    context.read<ThemeBloc>().add(
                      const ThemeChangedEvent(ThemeMode.system),
                    );
                    Navigator.pop(sheetContext);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: AppDimensions.md),
              // Profile Header Card
              _buildProfileHeader(context),
              const SizedBox(height: AppDimensions.lg),

              // Stats Row (bookings, exp, earnings)
              _buildStatsRow(context),
              const SizedBox(height: AppDimensions.lg),

              // Settings Category 1: Account
              _buildSectionTitle('ACCOUNT'),
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    _buildSettingsTile(
                      icon: Icons.person_outline,
                      title: 'Edit Profile',
                      onTap: () {},
                    ),
                    const Divider(height: 1),
                    _buildSettingsTile(
                      icon: Icons.workspace_premium_outlined,
                      title: 'Experience & Services',
                      onTap: () {},
                    ),
                    const Divider(height: 1),
                    _buildSettingsTile(
                      icon: Icons.phone_outlined,
                      title: 'Contact Details',
                      onTap: () {},
                    ),
                    const Divider(height: 1),
                    _buildSettingsTile(
                      icon: Icons.map_outlined,
                      title: 'Service Location',
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.lg),

              // Settings Category 2: Preferences & Subscriptions
              _buildSectionTitle('PREFERENCES & SERVICES'),
              AppCard(
                padding: EdgeInsets.zero,
                child: Column(
                  children: [
                    BlocBuilder<ThemeBloc, ThemeState>(
                      builder: (context, state) {
                        String modeText = 'System Default';
                        if (state.themeMode == ThemeMode.light)
                          modeText = 'Light Mode';
                        if (state.themeMode == ThemeMode.dark)
                          modeText = 'Dark Mode';

                        return _buildSettingsTile(
                          icon: Icons.color_lens_outlined,
                          title: 'Theme Mode',
                          trailingText: modeText,
                          onTap: () =>
                              _showThemeSelector(context, state.themeMode),
                        );
                      },
                    ),
                    const Divider(height: 1),
                    _buildSettingsTile(
                      icon: Icons.card_membership_outlined,
                      title: 'My Subscription',
                      onTap: () {
                        context.push('/subscription');
                      },
                    ),
                    const Divider(height: 1),
                    _buildSettingsTile(
                      icon: Icons.notifications_none_outlined,
                      title: 'Notifications',
                      onTap: () {},
                    ),
                    const Divider(height: 1),
                    _buildSettingsTile(
                      icon: Icons.security_outlined,
                      title: 'User Agreements',
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppDimensions.xl),

              // Sign Out Button
              SizedBox(
                width: double.infinity,
                child: SecondaryButton(
                  text: 'Sign Out',
                  borderColor: AppColors.error,
                  textColor: AppColors.errorLight,
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Sign out simulated successfully.'),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppDimensions.lg),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildProfileHeader(BuildContext context) {
    return Column(
      children: [
        const AppAvatar(name: 'Pandit Iyer', radius: 48),
        const SizedBox(height: AppDimensions.md),
        AppText.headlineMedium('Pandit Iyer'),
        const SizedBox(height: 4),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.star, color: AppColors.accentGold, size: 16),
            const SizedBox(width: 4),
            AppText.bodyMedium(
              '4.9 (142 reviews)',
              fontWeight: FontWeight.bold,
            ),
          ],
        ),
        const SizedBox(height: 4),
        const AppText(
          '+91 98765 43210  •  Chennai, Tamil Nadu',
          color: AppColors.grey,
        ),
        const SizedBox(height: AppDimensions.sm),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(AppDimensions.radiusSmall),
          ),
          child: const AppText(
            'ACTIVE MEMBER',
            fontSize: 10,
            fontWeight: FontWeight.bold,
            color: AppColors.primaryLight,
          ),
        ),
      ],
    );
  }

  Widget _buildStatsRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildMiniStat('142', 'Bookings'),
        _buildMiniDivider(context),
        _buildMiniStat('12 Yrs', 'Experience'),
        _buildMiniDivider(context),
        _buildMiniStat('₹2.4L', 'Earnings'),
      ],
    );
  }

  Widget _buildMiniStat(String val, String label) {
    return Column(
      children: [
        AppText(
          val,
          fontSize: 18,
          fontWeight: FontWeight.w900,
          color: AppColors.primaryLight,
        ),
        const SizedBox(height: 2),
        AppText(label, fontSize: 11, color: AppColors.grey),
      ],
    );
  }

  Widget _buildMiniDivider(BuildContext context) {
    return Container(
      width: 1,
      height: 24,
      color: Theme.of(context).dividerColor.withValues(alpha: 0.2),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(left: 4, bottom: AppDimensions.sm),
        child: AppText(
          title,
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: AppColors.grey,
        ),
      ),
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    String? trailingText,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.grey, size: 20),
      title: AppText(title, fontSize: 13, fontWeight: FontWeight.bold),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (trailingText != null) ...[
            AppText(trailingText, fontSize: 12, color: AppColors.grey),
            const SizedBox(width: AppDimensions.sm),
          ],
          const Icon(Icons.chevron_right, color: AppColors.grey, size: 18),
        ],
      ),
      onTap: onTap,
    );
  }
}
