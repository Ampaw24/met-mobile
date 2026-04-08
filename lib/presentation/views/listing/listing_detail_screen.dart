import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import '../../../app/router/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_typography.dart';
import '../../../data/models/listing_model.dart';
import '../../viewmodels/listing/listing_detail_viewmodel.dart';
import '../../widgets/app_button.dart';

class ListingDetailScreen extends ConsumerWidget {
  const ListingDetailScreen({required this.listingId, super.key});
  final String listingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(listingDetailNotifierProvider(listingId));
    final notifier =
        ref.read(listingDetailNotifierProvider(listingId).notifier);

    if (state.isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (state.listing == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Text(state.errorMessage ?? 'Item not found',
              style: AppTypography.bodyMedium),
        ),
      );
    }

    final listing = state.listing!;

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text(
          listing.title,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.share_outlined),
            onPressed: () {},
          ),
          IconButton(
            icon: Icon(
              state.isSaved ? Icons.favorite : Icons.favorite_border,
              color: state.isSaved ? AppColors.error : null,
            ),
            onPressed: notifier.toggleSaved,
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ImageCarousel(
                    imageUrls: listing.imageUrls,
                    currentIndex: state.currentImageIndex,
                    onPageChanged: notifier.setImageIndex,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(listing.title, style: AppTypography.headlineMedium),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          '\$${listing.price.toStringAsFixed(2)}',
                          style: AppTypography.pricePrimary
                              .copyWith(fontSize: 22),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          listing.condition.label,
                          style: AppTypography.bodyMedium
                              .copyWith(color: AppColors.textSecondary),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        const Divider(),
                        const SizedBox(height: AppSpacing.lg),
                        // Seller info
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 24,
                              backgroundColor: AppColors.primaryLight,
                              child: const Icon(Icons.person,
                                  color: AppColors.primary),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('VibeMarket Seller',
                                      style: AppTypography.titleMedium),
                                  Text(
                                    listing.location ?? 'Unknown location',
                                    style: AppTypography.bodySmall,
                                  ),
                                  Row(
                                    children: [
                                      const Icon(Icons.star,
                                          size: 14, color: Colors.amber),
                                      const SizedBox(width: 2),
                                      Text(
                                        listing.rating.toStringAsFixed(1),
                                        style: AppTypography.bodySmall,
                                      ),
                                      const Text(' Rating',
                                          style: TextStyle(
                                              fontSize: 12,
                                              color: AppColors.textSecondary)),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        const Divider(),
                        const SizedBox(height: AppSpacing.lg),
                        Text('Product Description',
                            style: AppTypography.titleLarge),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          listing.description ?? 'No description provided.',
                          style: AppTypography.bodyMedium
                              .copyWith(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          _BottomActions(
            onChatSeller: () => context.pushNamed(
              AppRoutes.chatDetailName,
              pathParameters: {'conversationId': listingId},
            ),
            onBuyNow: () => context.pushNamed(
              AppRoutes.orderSummaryName,
              pathParameters: {'listingId': listingId},
            ),
          ),
        ],
      ),
    );
  }
}

class _ImageCarousel extends StatefulWidget {
  const _ImageCarousel({
    required this.imageUrls,
    required this.currentIndex,
    required this.onPageChanged,
  });
  final List<String> imageUrls;
  final int currentIndex;
  final void Function(int) onPageChanged;

  @override
  State<_ImageCarousel> createState() => _ImageCarouselState();
}

class _ImageCarouselState extends State<_ImageCarousel> {
  late final PageController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PageController(initialPage: widget.currentIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.imageUrls.isEmpty) {
      return Container(
        height: 280,
        color: AppColors.surfaceVariant,
        child: const Icon(Icons.image_outlined,
            size: 60, color: AppColors.textHint),
      );
    }
    return Stack(
      alignment: Alignment.bottomCenter,
      children: [
        SizedBox(
          height: 280,
          child: PageView.builder(
            controller: _controller,
            itemCount: widget.imageUrls.length,
            onPageChanged: widget.onPageChanged,
            itemBuilder: (_, i) => CachedNetworkImage(
              imageUrl: widget.imageUrls[i],
              fit: BoxFit.cover,
              errorWidget: (ctx, url, err) => Container(
                color: AppColors.surfaceVariant,
                child: const Icon(Icons.broken_image_outlined,
                    color: AppColors.textHint, size: 50),
              ),
            ),
          ),
        ),
        if (widget.imageUrls.length > 1)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: AnimatedSmoothIndicator(
              activeIndex: widget.currentIndex,
              count: widget.imageUrls.length,
              effect: const WormEffect(
                dotHeight: 8,
                dotWidth: 8,
                activeDotColor: AppColors.accent,
                dotColor: AppColors.white,
              ),
            ),
          ),
      ],
    );
  }
}

class _BottomActions extends StatelessWidget {
  const _BottomActions(
      {required this.onChatSeller, required this.onBuyNow});
  final VoidCallback onChatSeller;
  final VoidCallback onBuyNow;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: [
          Expanded(
            child: AppButton(
              label: 'Chat Seller',
              variant: AppButtonVariant.secondary,
              onPressed: onChatSeller,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: AppButton(
              label: 'Buy Now',
              variant: AppButtonVariant.outline,
              onPressed: onBuyNow,
            ),
          ),
        ],
      ),
    );
  }
}
