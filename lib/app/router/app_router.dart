import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../presentation/viewmodels/auth/auth_state.dart';
import '../../presentation/viewmodels/auth/auth_viewmodel.dart';
import '../../presentation/views/auth/forgot_password_screen.dart';
import '../../presentation/views/auth/login_screen.dart';
import '../../presentation/views/auth/signup_screen.dart';
import '../../presentation/views/chat/chat_screen.dart';
import '../../presentation/views/home/home_screen.dart';
import '../../presentation/views/listing/listing_detail_screen.dart';
import '../../presentation/views/listing/post_item_details_screen.dart';
import '../../presentation/views/listing/post_item_photos_screen.dart';
import '../../presentation/views/listing/review_submit_screen.dart';
import '../../presentation/views/onboarding/onboarding_screen.dart';
import '../../presentation/views/order/order_summary_screen.dart';
import '../../presentation/views/profile/profile_screen.dart';
import '../../presentation/views/splash/splash_screen.dart';
import '../../presentation/widgets/app_scaffold.dart';
import 'app_routes.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final authNotifier = ref.watch(authNotifierProvider.notifier);
  final authState = ref.watch(authNotifierProvider);

  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: GoRouterRefreshStream(authNotifier.stream),
    redirect: (context, state) {
      final isAuthenticated = authState is AuthAuthenticated;
      final isLoading = authState is AuthLoading || authState is AuthInitial;

      if (isLoading) return null;

      final authRoutes = {
        AppRoutes.login,
        AppRoutes.signUp,
        AppRoutes.forgotPassword,
        AppRoutes.onboarding,
        AppRoutes.splash,
      };
      final isOnAuthRoute = authRoutes.contains(state.matchedLocation);

      if (!isAuthenticated && !isOnAuthRoute) return AppRoutes.login;
      if (isAuthenticated && isOnAuthRoute) return AppRoutes.home;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: AppRoutes.splashName,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        name: AppRoutes.onboardingName,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: AppRoutes.loginName,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.signUp,
        name: AppRoutes.signUpName,
        builder: (context, state) => const SignUpScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        name: AppRoutes.forgotPasswordName,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: '/order/:listingId',
        name: AppRoutes.orderSummaryName,
        builder: (_, state) => OrderSummaryScreen(
          listingId: state.pathParameters['listingId']!,
        ),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppScaffold(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.home,
              name: AppRoutes.homeName,
              builder: (context, state) => const HomeScreen(),
              routes: [
                GoRoute(
                  path: AppRoutes.listingDetail,
                  name: AppRoutes.listingDetailName,
                  builder: (_, state) => ListingDetailScreen(
                    listingId: state.pathParameters['listingId']!,
                  ),
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.categories,
              name: AppRoutes.categoriesName,
              builder: (context, state) => const HomeScreen(),
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.sell,
              name: AppRoutes.sellName,
              builder: (context, state) => const PostItemPhotosScreen(),
              routes: [
                GoRoute(
                  path: AppRoutes.sellDetails,
                  name: AppRoutes.sellDetailsName,
                  builder: (context, state) => const PostItemDetailsScreen(),
                ),
                GoRoute(
                  path: AppRoutes.sellReview,
                  name: AppRoutes.sellReviewName,
                  builder: (context, state) => const ReviewSubmitScreen(),
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.chat,
              name: AppRoutes.chatName,
              builder: (context, state) => const ChatScreen(conversationId: ''),
              routes: [
                GoRoute(
                  path: AppRoutes.chatDetail,
                  name: AppRoutes.chatDetailName,
                  builder: (_, state) => ChatScreen(
                    conversationId: state.pathParameters['conversationId']!,
                  ),
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: AppRoutes.profile,
              name: AppRoutes.profileName,
              builder: (context, state) => const ProfileScreen(),
            ),
          ]),
        ],
      ),
    ],
  );
});

/// Makes GoRouter react to Riverpod auth state changes.
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.listen((_) => notifyListeners());
  }

  late final dynamic _subscription;

  @override
  void dispose() {
    // ignore: avoid_dynamic_calls
    _subscription.cancel();
    super.dispose();
  }
}
