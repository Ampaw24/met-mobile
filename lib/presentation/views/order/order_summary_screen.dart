import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_typography.dart';
import '../../../data/models/order_model.dart';
import '../../viewmodels/order/order_viewmodel.dart';
import '../../widgets/app_button.dart';

class OrderSummaryScreen extends ConsumerWidget {
  const OrderSummaryScreen({required this.listingId, super.key});
  final String listingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(orderNotifierProvider(listingId));
    final notifier = ref.read(orderNotifierProvider(listingId).notifier);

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
                Text('Order Confirmed!',
                    style: AppTypography.headlineMedium,
                    textAlign: TextAlign.center),
                const SizedBox(height: AppSpacing.xxxl),
                AppButton(
                  label: 'Back to Home',
                  onPressed: () => context.go('/home'),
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
          onPressed: () => context.pop(),
        ),
        title: const Text('Order Summary'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Order Summary', style: AppTypography.titleLarge),
                  const SizedBox(height: AppSpacing.md),
                  if (state.listing != null)
                    Card(
                      child: ListTile(
                        leading: Container(
                          width: 56,
                          height: 56,
                          decoration: BoxDecoration(
                            color: AppColors.surfaceVariant,
                            borderRadius:
                                BorderRadius.circular(AppSpacing.radiusSm),
                          ),
                          child: const Icon(Icons.image_outlined,
                              color: AppColors.textHint),
                        ),
                        title: Text(state.listing!.title,
                            style: AppTypography.titleMedium),
                        subtitle: const Text('Quantity: 1',
                            style: TextStyle(color: AppColors.textSecondary)),
                        trailing: Text(
                          '\$${state.listing!.price.toStringAsFixed(2)}',
                          style: AppTypography.titleMedium,
                        ),
                      ),
                    ),
                  const SizedBox(height: AppSpacing.sm),
                  if (state.listing != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.sm,
                          vertical: AppSpacing.sm),
                      child: Row(
                        children: [
                          Text('Subtotal',
                              style: AppTypography.titleMedium),
                          const Spacer(),
                          Text(
                            '\$${state.listing!.price.toStringAsFixed(2)}',
                            style: AppTypography.titleMedium,
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: AppSpacing.lg),
                  Text('Payment Method', style: AppTypography.titleLarge),
                  const SizedBox(height: AppSpacing.sm),
                  ...PaymentMethod.values.map((method) => _RadioOption<PaymentMethod>(
                        value: method,
                        groupValue: state.paymentMethod,
                        label: method.label,
                        icon: _paymentIcon(method),
                        onChanged: notifier.selectPaymentMethod,
                      )),
                  const SizedBox(height: AppSpacing.lg),
                  Text('Delivery Options', style: AppTypography.titleLarge),
                  const SizedBox(height: AppSpacing.sm),
                  ...DeliveryOption.values.map((option) => _RadioOption<DeliveryOption>(
                        value: option,
                        groupValue: state.deliveryOption,
                        label: option.label,
                        subtitle: option.subtitle,
                        icon: _deliveryIcon(option),
                        onChanged: notifier.selectDeliveryOption,
                      )),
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
              label: 'Confirm Order',
              onPressed: notifier.confirmOrder,
              isLoading: state.isLoading,
            ),
          ),
        ],
      ),
    );
  }

  IconData _paymentIcon(PaymentMethod method) => switch (method) {
        PaymentMethod.creditDebitCard => Icons.credit_card,
        PaymentMethod.applePay => Icons.apple,
        PaymentMethod.cashOnDelivery => Icons.inventory_2_outlined,
      };

  IconData _deliveryIcon(DeliveryOption option) => switch (option) {
        DeliveryOption.standardDelivery => Icons.local_shipping_outlined,
        DeliveryOption.storePickup => Icons.store_outlined,
      };
}

class _RadioOption<T> extends StatelessWidget {
  const _RadioOption({
    required this.value,
    required this.groupValue,
    required this.label,
    required this.icon,
    required this.onChanged,
    this.subtitle,
  });

  final T value;
  final T groupValue;
  final String label;
  final String? subtitle;
  final IconData icon;
  final void Function(T) onChanged;

  @override
  Widget build(BuildContext context) {
    final isSelected = value == groupValue;
    return GestureDetector(
      onTap: () => onChanged(value),
      child: Container(
        margin: const EdgeInsets.only(bottom: AppSpacing.sm),
        padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          border: Border.all(
            color: isSelected ? AppColors.accent : AppColors.border,
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(icon,
                size: 22,
                color: isSelected ? AppColors.accent : AppColors.textSecondary),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: AppTypography.titleMedium),
                  if (subtitle != null)
                    Text(subtitle!,
                        style: AppTypography.bodySmall
                            .copyWith(color: AppColors.textSecondary)),
                ],
              ),
            ),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.accent : AppColors.border,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.accent,
                        ),
                      ),
                    )
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
