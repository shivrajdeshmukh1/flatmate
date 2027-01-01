import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/state/app_state.dart';
import '../../../core/theme/app_colors.dart';

Future<void> showReportSheet(
  BuildContext context,
  WidgetRef ref, {
  required String targetName,
  required String targetUserId,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    builder: (sheetContext) => _ReportSheetContent(
      targetName: targetName,
      targetUserId: targetUserId,
      parentContext: context,
      ref: ref,
    ),
  );
}

class _ReportSheetContent extends StatefulWidget {
  const _ReportSheetContent({
    required this.targetName,
    required this.targetUserId,
    required this.parentContext,
    required this.ref,
  });

  final String targetName;
  final String targetUserId;
  final BuildContext parentContext;
  final WidgetRef ref;

  @override
  State<_ReportSheetContent> createState() => _ReportSheetContentState();
}

class _ReportSheetContentState extends State<_ReportSheetContent> {
  static const _reasons = [
    'Asking for deposit before visit',
    'Fake listing or misleading photos',
    'Spam or harassment',
    'Broker pretending to be owner',
    'Suspicious contact behavior',
  ];

  String _selectedReason = _reasons.first;
  bool _alsoBlock = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.surfaceBorder,
                  borderRadius: BorderRadius.circular(99),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Safety actions',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              'Report or block ${widget.targetName}. They will not be notified.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: _reasons.map((r) {
                return ChoiceChip(
                  label: Text(r),
                  selected: _selectedReason == r,
                  onSelected: (_) => setState(() => _selectedReason = r),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text(
                'Also block this user',
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
              ),
              subtitle: const Text(
                'Hides their profile, listings, and chats',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
              value: _alsoBlock,
              activeThumbColor: AppColors.danger,
              onChanged: (v) => setState(() => _alsoBlock = v),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      widget.ref
                          .read(appStateProvider.notifier)
                          .blockUser(widget.targetUserId);
                      Navigator.pop(context);
                      if (widget.parentContext.mounted) {
                        ScaffoldMessenger.of(widget.parentContext).showSnackBar(
                          SnackBar(
                            content: Text('${widget.targetName} blocked.'),
                          ),
                        );
                        if (widget.parentContext.canPop()) {
                          widget.parentContext.pop();
                        }
                      }
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.danger,
                      side: BorderSide(
                        color: AppColors.danger.withValues(alpha: 0.5),
                      ),
                    ),
                    child: const Text('Block Only'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      final notifier =
                          widget.ref.read(appStateProvider.notifier);
                      notifier.submitReport();
                      if (_alsoBlock) {
                        notifier.blockUser(widget.targetUserId);
                      }
                      Navigator.pop(context);
                      if (widget.parentContext.mounted) {
                        ScaffoldMessenger.of(widget.parentContext).showSnackBar(
                          const SnackBar(
                            content: Text(
                              'Report submitted. Thank you for keeping FlatMate safe.',
                            ),
                          ),
                        );
                        if (_alsoBlock && widget.parentContext.canPop()) {
                          widget.parentContext.pop();
                        }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.danger,
                    ),
                    child: const Text('Submit Report'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
