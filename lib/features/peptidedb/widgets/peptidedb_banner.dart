import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

class PeptideDbBanner extends StatelessWidget {
  const PeptideDbBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.warningBg,
        border: Border(
          bottom: BorderSide(color: AppColors.warning.withValues(alpha: 0.4)),
        ),
      ),
      child: const Row(
        children: [
          Icon(Icons.verified_user_outlined, color: AppColors.warning, size: 16),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              'Uso exclusivo por profissionais de saúde — não é prescrição.',
              style: TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: AppColors.warning,
              ),
            ),
          ),
        ],
      ),
    );
  }
}