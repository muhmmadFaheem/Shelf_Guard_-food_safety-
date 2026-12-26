import 'package:flutter/material.dart';
import 'package:shelf_guard_app/core/app_colors.dart';
import '../../models/scan_result_model.dart';

class ResultStatusCard extends StatelessWidget {
  final ScanResultModel result;
  final bool isColdStorage;

  const ResultStatusCard({
    super.key,
    required this.result,
    required this.isColdStorage,
  });

  @override
  Widget build(BuildContext context) {
    final Color statusColor = result.isFresh ? AppColors.freshBadge : AppColors.rottenBadge;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.cardWhite,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: statusColor.withOpacity(0.4), width: 1.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  result.foodItem,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textDark),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: statusColor.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  result.isFresh ? 'FRESH & SAFE' : 'SPOILED / DISCARD',
                  style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'AI Confidence: ${result.confidence.toStringAsFixed(1)}%',
            style: const TextStyle(color: AppColors.textMuted, fontSize: 14),
          ),
          const Divider(height: 24),
          if (result.isFresh) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.timer_outlined, color: AppColors.primaryGreen, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Q10 Est. Shelf-Life (${isColdStorage ? "4°C Fridge" : "25°C Ambient"}):',
                    style: const TextStyle(fontSize: 13, color: AppColors.textDark),
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  '${result.estimatedDaysLeft} Days',
                  style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.primaryGreen),
                ),
              ],
            ),
          ] else ...[
            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.warning_amber_rounded, color: AppColors.rottenBadge, size: 20),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Microbial spoilage detected. Recommend composting to support circular bio-economy.',
                    style: TextStyle(fontSize: 13, color: AppColors.rottenBadge),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
