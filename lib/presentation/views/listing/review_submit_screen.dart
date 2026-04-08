import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../app/router/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_typography.dart';
import '../../../data/models/listing_model.dart';
import '../../viewmodels/listing/post_item_viewmodel.dart';
import '../../widgets/app_button.dart';

class ReviewSubmitScreen extends ConsumerWidget {
  const ReviewSubmitScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(postItemNotifierProvider);
    final notifier = ref.read(postItemNotifierProvider.notifier);

    if (state.isSuccess) {
      return Scaffold(
        backgroundColor: AppColors.white,
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xxxl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle_outline,
                    size: 80, color: AppColors.success),
                const SizedBox(height: AppSpacing.xxl),
                Text('Listing Published!',
                    style: AppTypography.headlineMedium,
                    textAlign: TextAlign.center),
                const SizedBox(height: AppSpacing.sm),
                Text('Your item is now live on VibeMarket.',
                    style: AppTypography.bodyMedium
                        .copyWith(color: AppColors.textSecondary),
                    textAlign: TextAlign.center),
                const SizedBox(height: AppSpacing.xxxl),
                AppButton(
                  label: 'Back to Home',
                  onPressed: () => context.goNamed(AppRoutes.homeName),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            notifier.goBack();
            context.pop();
          },
        ),
        title: const Text('Review & Submit'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Item Summary', style: AppTypography.titleLarge),
                  const SizedBox(height: AppSpacing.md),
                  // Photo grid
                  if (state.photos.isNotEmpty)
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: AppSpacing.sm,
                        mainAxisSpacing: AppSpacing.sm,
                        childAspectRatio: 1.2,
                      ),
                      itemCount: state.photos.length > 2
                          ? 2
                          : state.photos.length,
                      itemBuilder: (_, i) => ClipRRect(
                        borderRadius:
                            BorderRadius.circular(AppSpacing.radiusSm),
                        child: Image.network(
                          state.photos[i].path,
                          fit: BoxFit.cover,
                          errorBuilder: (ctx, err, st) => Container(
                            color: AppColors.surfaceVariant,
                            child: const Icon(Icons.image,
                                color: AppColors.textHint),
                          ),
                        ),
                      ),
                    ),
                  const SizedBox(height: AppSpacing.lg),
                  _SummaryCard(
                    title: 'General Details',
                    rows: [
                      _SummaryRow('Title:', state.title),
                      _SummaryRow('Category:', state.categoryId),
                      _SummaryRow(
                        'Condition:',
                        ListingCondition.values
                            .firstWhere(
                              (c) => c.name == state.condition,
                              orElse: () => ListingCondition.good,
                            )
                            .label,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _SummaryCard(
                    title: 'Pricing Details',
                    rows: [
                      _SummaryRow(
                        'Price:',
                        '\$${double.tryParse(state.price)?.toStringAsFixed(2) ?? state.price}',
                        valueColor: AppColors.primary,
                      ),
                    ],
                  ),
                  if (state.description.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.md),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Description',
                                style: AppTypography.titleMedium),
                            const SizedBox(height: AppSpacing.sm),
                            Text(state.description,
                                style: AppTypography.bodyMedium.copyWith(
                                    color: AppColors.textSecondary)),
                          ],
                        ),
                      ),
                    ),
                  ],
                  if (state.errorMessage != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Text(state.errorMessage!,
                        style: AppTypography.bodySmall
                            .copyWith(color: AppColors.error)),
                  ],
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: AppButton(
              label: 'Submit Listing',
              onPressed: notifier.submitListing,
              isLoading: state.isSubmitting,
            ),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.title, required this.rows});
  final String title;
  final List<_SummaryRow> rows;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: AppTypography.titleMedium),
            const SizedBox(height: AppSpacing.sm),
            ...rows,
          ],
        ),
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow(this.label, this.value, {this.valueColor});
  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        children: [
          Text(label,
              style: AppTypography.bodyMedium
                  .copyWith(color: AppColors.textSecondary)),
          const Spacer(),
          Text(
            value,
            style: AppTypography.titleMedium.copyWith(
                color: valueColor ?? AppColors.textPrimary),
          ),
        ],
      ),
    );
  }
}
