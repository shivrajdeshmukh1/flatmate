import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/state/app_state.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/formatters.dart';
import '../domain/app_notification.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  IconData _iconFor(NotificationType type) => switch (type) {
        NotificationType.match => Icons.auto_awesome_rounded,
        NotificationType.chatRequest => Icons.chat_bubble_rounded,
        NotificationType.message => Icons.mark_chat_unread_rounded,
        NotificationType.listing => Icons.home_rounded,
        NotificationType.safety => Icons.shield_outlined,
      };

  Color _colorFor(NotificationType type) => switch (type) {
        NotificationType.match => AppColors.success,
        NotificationType.chatRequest => AppColors.accentLight,
        NotificationType.message => AppColors.accentLight,
        NotificationType.listing => AppColors.accent,
        NotificationType.safety => AppColors.warning,
      };

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifications =
        ref.watch(appStateProvider.select((s) => s.notifications));

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: () =>
                ref.read(appStateProvider.notifier).markAllNotificationsRead(),
            child: const Text(
              'Mark all read',
              style: TextStyle(color: AppColors.accentLight),
            ),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: notifications.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final n = notifications[index];
          final color = _colorFor(n.type);
          return InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () {
              if (n.route != null) context.push(n.route!);
            },
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: n.isRead ? AppColors.surface : AppColors.accentSoft,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: n.isRead
                      ? AppColors.surfaceBorder
                      : AppColors.accent.withValues(alpha: 0.45),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: color.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(_iconFor(n.type), color: color, size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                n.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            Text(
                              AppFormatters.timeAgo(n.createdAt),
                              style: const TextStyle(
                                fontSize: 11,
                                color: AppColors.textMuted,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          n.body,
                          style: const TextStyle(
                            fontSize: 13,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
