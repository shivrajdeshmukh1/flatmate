import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/state/app_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/safety_banner.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  Future<void> _confirmAction(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmLabel,
    required bool destructive,
    required VoidCallback onConfirm,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(110, 42),
              backgroundColor:
                  destructive ? AppColors.danger : AppColors.accent,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(confirmLabel),
          ),
        ],
      ),
    );
    if (confirmed == true) onConfirm();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(appStateProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const DepositWarningBanner(),
          const SizedBox(height: 18),
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.surfaceBorder),
            ),
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(
                    Icons.verified_user_outlined,
                    color: AppColors.accentLight,
                  ),
                  title: const Text('Stay logged in'),
                  subtitle: const Text(
                    'Keep your session active across app restarts',
                    style: TextStyle(fontSize: 12),
                  ),
                  activeThumbColor: AppColors.accentLight,
                  value: state.stayLoggedIn,
                  onChanged: (v) =>
                      ref.read(appStateProvider.notifier).setStayLoggedIn(v),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(
                    Icons.lock_outline_rounded,
                    color: AppColors.success,
                  ),
                  title: const Text('Privacy protection'),
                  subtitle: const Text(
                    'Phone, email & exact address are never public',
                    style: TextStyle(fontSize: 12),
                  ),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(
                    Icons.block_rounded,
                    color: AppColors.warning,
                  ),
                  title: const Text('Blocked users'),
                  subtitle: Text('${state.blockedUserIds.length} blocked'),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/blocked-users'),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(
                    Icons.phone_android_rounded,
                    color: AppColors.textSecondary,
                  ),
                  title: const Text('Phone OTP verification'),
                  subtitle: const Text('Coming in Phase 6'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.surfaceBorder),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(
                    Icons.logout_rounded,
                    color: AppColors.textPrimary,
                  ),
                  title: const Text('Log out'),
                  onTap: () => _confirmAction(
                    context,
                    title: 'Log out?',
                    message:
                        'You can sign back in anytime. In Phase 2 this will clear your Supabase session.',
                    confirmLabel: 'Log out',
                    destructive: false,
                    onConfirm: () {
                      ref.read(appStateProvider.notifier).logout();
                      context.go('/login');
                    },
                  ),
                ),
                const Divider(),
                ListTile(
                  leading: const Icon(
                    Icons.delete_forever_rounded,
                    color: AppColors.danger,
                  ),
                  title: const Text(
                    'Delete account',
                    style: TextStyle(color: AppColors.danger),
                  ),
                  subtitle: const Text(
                    'Permanently deletes your profile, photos & listings',
                    style: TextStyle(fontSize: 12),
                  ),
                  onTap: () => _confirmAction(
                    context,
                    title: 'Delete account?',
                    message:
                        'This action cannot be undone. In Phase 2+ it will securely remove all data via a Supabase Edge Function.',
                    confirmLabel: 'Delete',
                    destructive: true,
                    onConfirm: () {
                      ref.read(appStateProvider.notifier).deleteAccountMock();
                      context.go('/onboarding');
                    },
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Center(
            child: Text(
              'FlatMate v0.1.0 • Phase 1 (Sample Data)',
              style: TextStyle(
                color: AppColors.textMuted,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
