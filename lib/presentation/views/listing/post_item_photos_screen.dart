import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../../../app/router/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_typography.dart';
import '../../viewmodels/listing/post_item_viewmodel.dart';
import '../../widgets/app_button.dart';

class PostItemPhotosScreen extends ConsumerWidget {
  const PostItemPhotosScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(postItemNotifierProvider);
    final notifier = ref.read(postItemNotifierProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(title: const Text('Post Item')),
      body: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Upload Your Product Photos',
                style: AppTypography.headlineMedium),
            const SizedBox(height: AppSpacing.lg),
            // Upload box
            GestureDetector(
              onTap: () async {
                final picker = ImagePicker();
                final files = await picker.pickMultiImage();
                if (files.isNotEmpty) notifier.addPhotos(files);
              },
              child: Container(
                width: double.infinity,
                height: 160,
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                  border: Border.all(
                      color: AppColors.primary,
                      width: 1.5,
                      style: BorderStyle.solid),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add,
                        size: 40,
                        color: AppColors.primary.withValues(alpha: 0.7)),
                    const SizedBox(height: AppSpacing.sm),
                    Text('Add Photos',
                        style: AppTypography.titleMedium
                            .copyWith(color: AppColors.primary)),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      'Tap to upload or drag and drop your images (up to 8)',
                      style: AppTypography.bodySmall,
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ),
            if (state.errorMessage != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(state.errorMessage!,
                  style: AppTypography.bodySmall
                      .copyWith(color: AppColors.error)),
            ],
            if (state.photos.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.lg),
              Expanded(
                child: GridView.builder(
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: AppSpacing.sm,
                    mainAxisSpacing: AppSpacing.sm,
                  ),
                  itemCount: state.photos.length,
                  itemBuilder: (_, i) => Stack(
                    fit: StackFit.expand,
                    children: [
                      ClipRRect(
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
                      Positioned(
                        top: 4,
                        right: 4,
                        child: GestureDetector(
                          onTap: () => notifier.removePhoto(i),
                          child: Container(
                            width: 24,
                            height: 24,
                            decoration: const BoxDecoration(
                              color: AppColors.error,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.close,
                                color: AppColors.white, size: 14),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ] else
              const Spacer(),
            const SizedBox(height: AppSpacing.lg),
            AppButton(
              label: 'Continue',
              onPressed: state.photos.isNotEmpty
                  ? () {
                      notifier.goToDetails();
                      context.goNamed(AppRoutes.sellDetailsName);
                    }
                  : null,
            ),
          ],
        ),
      ),
    );
  }
}
