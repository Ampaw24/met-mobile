import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../app/router/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/utils/validators.dart';
import '../../../data/models/listing_model.dart';
import '../../viewmodels/listing/post_item_viewmodel.dart';
import '../../widgets/app_button.dart';
import '../../widgets/app_text_field.dart';

class PostItemDetailsScreen extends ConsumerStatefulWidget {
  const PostItemDetailsScreen({super.key});

  @override
  ConsumerState<PostItemDetailsScreen> createState() =>
      _PostItemDetailsScreenState();
}

class _PostItemDetailsScreenState
    extends ConsumerState<PostItemDetailsScreen> {
  final _formKey = GlobalKey<FormState>();

  final _conditions = ListingCondition.values
      .map((c) => DropdownMenuItem(value: c.name, child: Text(c.label)))
      .toList();

  final _categories = [
    DropdownMenuItem(value: 'clothes', child: const Text('Clothes')),
    DropdownMenuItem(value: 'shoes', child: const Text('Shoes')),
    DropdownMenuItem(value: 'electronics', child: const Text('Electronics')),
    DropdownMenuItem(value: 'cosmetics', child: const Text('Cosmetics')),
  ];

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(postItemNotifierProvider);
    final notifier = ref.read(postItemNotifierProvider.notifier);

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
        title: const Text('Item Details'),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Item Title', style: AppTypography.titleMedium),
                    const SizedBox(height: AppSpacing.sm),
                    AppTextField(
                      hint: 'Stylish denim jacket, size M',
                      initialValue: state.title,
                      textInputAction: TextInputAction.next,
                      onChanged: notifier.setTitle,
                      validator: AppValidators.title,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text('Category', style: AppTypography.titleMedium),
                    const SizedBox(height: AppSpacing.sm),
                    _DropdownField(
                      hint: 'Select a category',
                      value: state.categoryId.isEmpty ? null : state.categoryId,
                      items: _categories,
                      onChanged: (v) => notifier.setCategoryId(v ?? ''),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text('Price (USD)', style: AppTypography.titleMedium),
                    const SizedBox(height: AppSpacing.sm),
                    AppTextField(
                      hint: '25.00',
                      prefixIcon: Icons.attach_money,
                      initialValue: state.price,
                      keyboardType: const TextInputType.numberWithOptions(
                          decimal: true),
                      textInputAction: TextInputAction.next,
                      onChanged: notifier.setPrice,
                      validator: AppValidators.price,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text('Condition', style: AppTypography.titleMedium),
                    const SizedBox(height: AppSpacing.sm),
                    _DropdownField(
                      hint: 'Select condition',
                      value: state.condition.isEmpty ? null : state.condition,
                      items: _conditions,
                      onChanged: (v) => notifier.setCondition(v ?? ''),
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text('Description', style: AppTypography.titleMedium),
                    const SizedBox(height: AppSpacing.sm),
                    AppTextField(
                      hint:
                          'Describe your item in detail: its features, any flaws, dimensions, and what makes it special. Max 500 characters.',
                      initialValue: state.description,
                      maxLines: 5,
                      maxLength: 500,
                      textInputAction: TextInputAction.done,
                      onChanged: notifier.setDescription,
                      validator: (v) =>
                          AppValidators.description(v, maxLength: 500),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: AppButton(
                label: 'Review Item',
                onPressed: () {
                  if (_formKey.currentState?.validate() ?? false) {
                    notifier.goToReview();
                    context.goNamed(AppRoutes.sellReviewName);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DropdownField extends StatelessWidget {
  const _DropdownField({
    required this.hint,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  final String hint;
  final String? value;
  final List<DropdownMenuItem<String>> items;
  final void Function(String?) onChanged;

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      hint: Text(hint,
          style: AppTypography.bodyMedium
              .copyWith(color: AppColors.textHint)),
      items: items,
      onChanged: onChanged,
      validator: (v) => v == null ? 'Please select an option' : null,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.surface,
        contentPadding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg, vertical: AppSpacing.md),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
          borderSide:
              const BorderSide(color: AppColors.primary, width: 1.5),
        ),
      ),
    );
  }
}
