import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/services/api/api_client.dart';
import '../data/services/api/auth_api_service.dart';
import '../data/services/api/chat_api_service.dart';
import '../data/services/api/listing_api_service.dart';
import '../data/services/api/order_api_service.dart';
import '../data/services/local/auth_local_service.dart';
import '../data/services/local/prefs_service.dart';

// ── Local Storage ─────────────────────────────────────────────────────────────

final flutterSecureStorageProvider = Provider<FlutterSecureStorage>(
  (ref) => const FlutterSecureStorage(),
);

final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('Override in ProviderScope'),
);

final authLocalServiceProvider = Provider<AuthLocalService>(
  (ref) => AuthLocalService(ref.watch(flutterSecureStorageProvider)),
);

final prefsServiceProvider = Provider<PrefsService>(
  (ref) => PrefsService(ref.watch(sharedPreferencesProvider)),
);

// ── API ───────────────────────────────────────────────────────────────────────

final apiClientProvider = Provider<ApiClient>(
  (ref) => ApiClient(ref.watch(authLocalServiceProvider)),
);

final authApiServiceProvider = Provider<AuthApiService>(
  (ref) => AuthApiService(ref.watch(apiClientProvider).dio),
);

final listingApiServiceProvider = Provider<ListingApiService>(
  (ref) => ListingApiService(ref.watch(apiClientProvider).dio),
);

final chatApiServiceProvider = Provider<ChatApiService>(
  (ref) => ChatApiService(ref.watch(apiClientProvider).dio),
);

final orderApiServiceProvider = Provider<OrderApiService>(
  (ref) => OrderApiService(ref.watch(apiClientProvider).dio),
);
