class AppRoutes {
  AppRoutes._();

  // Auth / pre-login
  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String signUp = '/sign-up';
  static const String forgotPassword = '/forgot-password';

  // Shell tabs
  static const String home = '/home';
  static const String categories = '/categories';
  static const String sell = '/sell';
  static const String chat = '/chat';
  static const String profile = '/profile';

  // Nested routes
  static const String listingDetail = 'listing/:listingId';
  static const String sellDetails = 'details';
  static const String sellReview = 'review';
  static const String chatDetail = ':conversationId';
  static const String orderSummary = '/order/:listingId';

  // Named routes (for go-named navigation)
  static const String splashName = 'splash';
  static const String onboardingName = 'onboarding';
  static const String loginName = 'login';
  static const String signUpName = 'sign-up';
  static const String forgotPasswordName = 'forgot-password';
  static const String homeName = 'home';
  static const String categoriesName = 'categories';
  static const String sellName = 'sell';
  static const String chatName = 'chat';
  static const String profileName = 'profile';
  static const String listingDetailName = 'listing-detail';
  static const String sellDetailsName = 'sell-details';
  static const String sellReviewName = 'sell-review';
  static const String chatDetailName = 'chat-detail';
  static const String orderSummaryName = 'order-summary';
}
