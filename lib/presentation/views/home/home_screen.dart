import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../app/router/app_routes.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_typography.dart';
import '../../../core/utils/responsive_util.dart';
import '../../../data/models/category_model.dart';
import '../../../data/models/listing_model.dart';
import '../../viewmodels/home/home_viewmodel.dart';
import '../../widgets/product_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(homeNotifierProvider);
    final padding = ResponsiveUtil.pagePadding(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            _HomeAppBar(padding: padding),
            _CategoryTabBar(
              categories: AppCategories.values,
              selectedId: state.selectedCategoryId,
              onSelect: (id) =>
                  ref.read(homeNotifierProvider.notifier).selectCategory(id),
              padding: padding,
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: ref.read(homeNotifierProvider.notifier).refresh,
                color: AppColors.primary,
                child: _buildBody(context, state, padding),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(
      BuildContext context, HomeState state, double padding) {
    if (state.isLoading && state.listings.isEmpty) {
      return const _ShimmerGrid();
    }
    if (state.errorMessage != null && state.listings.isEmpty) {
      return Center(
        child: Text(state.errorMessage!,
            style: AppTypography.bodyMedium
                .copyWith(color: AppColors.textSecondary)),
      );
    }
    return _ListingsGrid(
        listings: state.listings,
        padding: padding,
        context: context);
  }
}

class _HomeAppBar extends StatelessWidget {
  const _HomeAppBar({required this.padding});
  final double padding;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
          horizontal: padding, vertical: AppSpacing.sm),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: AppColors.accent,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.shopping_bag_outlined,
                color: AppColors.white, size: 20),
          ),
          const Spacer(),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            color: AppColors.textPrimary,
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search),
            color: AppColors.textPrimary,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

class _CategoryTabBar extends StatelessWidget {
  const _CategoryTabBar({
    required this.categories,
    required this.selectedId,
    required this.onSelect,
    required this.padding,
  });

  final List<CategoryModel> categories;
  final String selectedId;
  final void Function(String) onSelect;
  final double padding;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: padding),
        separatorBuilder: (context2, index) =>
            const SizedBox(width: AppSpacing.sm),
        itemCount: categories.length,
        itemBuilder: (_, i) {
          final cat = categories[i];
          final isSelected = cat.id == selectedId;
          return GestureDetector(
            onTap: () => onSelect(cat.id),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg, vertical: AppSpacing.xs),
              decoration: BoxDecoration(
                color: isSelected
                    ? AppColors.accent
                    : AppColors.surfaceVariant,
                borderRadius:
                    BorderRadius.circular(AppSpacing.radiusFull),
              ),
              child: Text(
                cat.name,
                style: AppTypography.labelMedium.copyWith(
                  color:
                      isSelected ? AppColors.white : AppColors.textPrimary,
                  fontWeight: isSelected
                      ? FontWeight.w600
                      : FontWeight.w400,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _ListingsGrid extends StatelessWidget {
  const _ListingsGrid({
    required this.listings,
    required this.padding,
    required this.context,
  });

  final List<ListingModel> listings;
  final double padding;
  final BuildContext context;

  @override
  Widget build(BuildContext ctx) {
    if (listings.isEmpty) {
      return const Center(
        child: Text('No items found',
            style: TextStyle(color: AppColors.textSecondary)),
      );
    }
    return CustomScrollView(
      slivers: [
        SliverPadding(
          padding: EdgeInsets.fromLTRB(
              padding, AppSpacing.lg, padding, AppSpacing.lg),
          sliver: SliverToBoxAdapter(
            child: Text('Trending Items',
                style: AppTypography.headlineMedium),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: padding),
          sliver: SliverGrid(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: ResponsiveUtil.gridColumnCount(ctx),
              childAspectRatio: 0.68,
              crossAxisSpacing: AppSpacing.md,
              mainAxisSpacing: AppSpacing.md,
            ),
            delegate: SliverChildBuilderDelegate(
              (_, i) => ProductCard(
                listing: listings[i],
                onTap: () => ctx.pushNamed(
                  AppRoutes.listingDetailName,
                  pathParameters: {'listingId': listings[i].id},
                ),
              ),
              childCount: listings.length,
            ),
          ),
        ),
        const SliverPadding(padding: EdgeInsets.only(bottom: AppSpacing.xxl)),
      ],
    );
  }
}

class _ShimmerGrid extends StatelessWidget {
  const _ShimmerGrid();

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(AppSpacing.lg),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: ResponsiveUtil.gridColumnCount(context),
        childAspectRatio: 0.68,
        crossAxisSpacing: AppSpacing.md,
        mainAxisSpacing: AppSpacing.md,
      ),
      itemCount: 6,
      itemBuilder: (context2, index) => Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        ),
      ),
    );
  }
}
