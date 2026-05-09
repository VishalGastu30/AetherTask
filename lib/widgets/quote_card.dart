import 'package:flutter/material.dart';
import '../models/quote_model.dart';
import '../theme/app_colors.dart';
import 'loading_shimmer.dart';

class QuoteCard extends StatelessWidget {
  final Quote? quote;
  final bool isLoading;
  final bool hasError;
  final VoidCallback? onRefresh;

  const QuoteCard({
    super.key,
    this.quote,
    this.isLoading = false,
    this.hasError = false,
    this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.bgCard,
        gradient: AppColors.cardGradient,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.borderSubtle, width: 1),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (onRefresh != null)
            Align(
              alignment: Alignment.topRight,
              child: GestureDetector(
                onTap: onRefresh,
                child: const Icon(Icons.refresh, size: 20, color: AppColors.textTertiary),
              ),
            ),
          if (isLoading)
            const LoadingShimmer(count: 2)
          else if (hasError || quote == null)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Focus on what matters.',
                  style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontStyle: FontStyle.italic,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                const Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '— AetherTask',
                    style: TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  quote!.content,
                  style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 15,
                    fontStyle: FontStyle.italic,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '— ${quote!.author}',
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 13,
                    ),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}
