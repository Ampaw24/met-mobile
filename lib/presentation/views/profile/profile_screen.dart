import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../app/router/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_typography.dart';
import '../../../data/models/listing_model.dart';
import '../../viewmodels/profile/profile_viewmodel.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(profileNotifierProvider);
    final notifier = ref.read(profileNotifierProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: notifier.fetchProfile,
        color: AppColors.primary,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Avatar
              CircleAvatar(
                radius: 44,
                backgroundColor: AppColors.primaryLight,
                child: const Icon(Icons.person,
                    color: AppColors.primary, size: 48),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text('VibeMarket User', style: AppTypography.titleLarge),
              const SizedBox(height: AppSpacing.sm),
              OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(120, 36),
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.xl),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(AppSpacing.radiusFull),
                  ),
                ),
                child: const Text('Edit Profile'),
              ),
              const SizedBox(height: AppSpacing.xxl),
              // My Listings
              Align(
                alignment: Alignment.centerLeft,
                child:
                    Text('My Listings', style: AppTypography.titleLarge),
              ),
              const SizedBox(height: AppSpacing.md),
              if (state.isLoading)
                const Center(child: CircularProgressIndicator())
              else if (state.myListings.isEmpty)
                const _EmptyListings()
              else
                ...state.myListings
                    .map((l) => _MyListingCard(listing: l, context: context)),
              const SizedBox(height: AppSpacing.xxl),
              // Saved Items
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Saved Items', style: AppTypography.titleLarge),
              ),
              const SizedBox(height: AppSpacing.md),
              if (state.savedItems.isEmpty)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
                  child: Text('No saved items',
                      style:
                          TextStyle(color: AppColors.textSecondary)),
                )
              else
                SizedBox(
                  height: 140,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    separatorBuilder: (context2, index) =>
                        const SizedBox(width: AppSpacing.sm),
                    itemCount: state.savedItems.length,
                    itemBuilder: (_, i) =>
                        _SavedItemCard(listing: state.savedItems[i]),
                  ),
                ),
              const SizedBox(height: AppSpacing.xxl),
              // Logout
              SizedBox(
                width: double.infinity,
                height: AppSpacing.buttonHeight,
                child: ElevatedButton(
                  onPressed: () async {
                    await notifier.logout();
                    if (context.mounted) {
                      context.goNamed(AppRoutes.loginName);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.error,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(AppSpacing.radiusMd),
                    ),
                  ),
                  child: const Text('Logout',
                      style: AppTypography.labelLarge),
                ),
              ),
              const SizedBox(height: AppSpacing.xxxl),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyListings extends StatelessWidget {
  const _EmptyListings();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.xl),
      child: Column(
        children: [
          Icon(Icons.inventory_2_outlined,
              size: 48, color: AppColors.textHint),
          SizedBox(height: AppSpacing.sm),
          Text('No listings yet',
              style: TextStyle(color: AppColors.textSecondary)),
        ],
      ),
    );
  }
}

class _MyListingCard extends StatelessWidget {
  const _MyListingCard(
      {required this.listing, required this.context});
  final ListingModel listing;
  final BuildContext context;

  @override
  Widget build(BuildContext ctx) {
    final isActive = listing.status == ListingStatus.active;
    return Card(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.sm),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              height: 140,
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
              ),
              child: const Icon(Icons.image_outlined,
                  color: AppColors.textHint, size: 40),
            ),
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: Text(listing.title,
                      style: AppTypography.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                ),
                const SizedBox(width: AppSpacing.sm),
                Text('\$${listing.price.toStringAsFixed(2)}',
                    style: AppTypography.price.copyWith(fontSize: 15)),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                _StatusChip(label: listing.categoryId, isCategory: true),
                const SizedBox(width: AppSpacing.xs),
                _StatusChip(
                  label: isActive ? 'Active' : 'Sold',
                  isActive: isActive,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            SizedBox(
              width: double.infinity,
              height: 36,
              child: ElevatedButton(
                onPressed: () => context.pushNamed(
                  AppRoutes.listingDetailName,
                  pathParameters: {'listingId': listing.id},
                ),
                child: const Text('View Details'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    this.isCategory = false,
    this.isActive = true,
  });
  final String label;
  final bool isCategory;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color textColor;
    if (isCategory) {
      bg = AppColors.accentLight;
      textColor = AppColors.accentDark;
    } else if (isActive) {
      bg = AppColors.chipActive;
      textColor = AppColors.chipActiveText;
    } else {
      bg = AppColors.chipSold;
      textColor = AppColors.chipSoldText;
    }
    return Container(
      padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.sm, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Text(label,
          style: AppTypography.labelSmall.copyWith(color: textColor)),
    );
  }
}

class _SavedItemCard extends StatelessWidget {
  const _SavedItemCard({required this.listing});
  final ListingModel listing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius:
                      BorderRadius.circular(AppSpacing.radiusSm),
                  child: Container(
                    color: AppColors.surfaceVariant,
                    width: double.infinity,
                    child: const Icon(Icons.image_outlined,
                        color: AppColors.textHint),
                  ),
                ),
                Positioned(
                  top: 4,
                  right: 4,
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.favorite_border,
                        size: 16, color: AppColors.error),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(listing.title,
              style: AppTypography.bodySmall,
              maxLines: 1,
              overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
