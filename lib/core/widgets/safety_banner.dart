import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Prominent safety warning reminding users never to pay a deposit before visiting.
class DepositWarningBanner extends StatelessWidget {
  const DepositWarningBanner({
    super.key,
    this.compact = false,
  });

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 12 : 14,
        vertical: compact ? 10 : 12,
      ),
      decoration: BoxDecoration(
        color: AppColors.warningSoft,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.warning.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.shield_outlined,
            color: AppColors.warning,
            size: compact ? 18 : 20,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              compact
                  ? 'Safety tip: Never pay a deposit before visiting in person.'
                  : 'Stay safe: Never pay a deposit, token, or booking fee before visiting the flat and meeting the owner in person.',
              style: TextStyle(
                color: AppColors.textPrimary,
                fontSize: compact ? 12 : 13,
                height: 1.35,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
