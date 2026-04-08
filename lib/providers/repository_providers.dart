import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/repositories/auth_repository.dart';
import '../data/repositories/chat_repository.dart';
import '../data/repositories/listing_repository.dart';
import '../data/repositories/order_repository.dart';
import '../domain/repositories/i_auth_repository.dart';
import '../domain/repositories/i_chat_repository.dart';
import '../domain/repositories/i_listing_repository.dart';
import '../domain/repositories/i_order_repository.dart';
import 'service_providers.dart';

final authRepositoryProvider = Provider<IAuthRepository>(
  (ref) => AuthRepository(
    ref.watch(authApiServiceProvider),
    ref.watch(authLocalServiceProvider),
  ),
);

final listingRepositoryProvider = Provider<IListingRepository>(
  (ref) => ListingRepository(ref.watch(listingApiServiceProvider)),
);

final chatRepositoryProvider = Provider<IChatRepository>(
  (ref) => ChatRepository(ref.watch(chatApiServiceProvider)),
);

final orderRepositoryProvider = Provider<IOrderRepository>(
  (ref) => OrderRepository(ref.watch(orderApiServiceProvider)),
);
