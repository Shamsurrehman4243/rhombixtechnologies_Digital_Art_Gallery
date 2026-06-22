import 'package:flutter/material.dart';

import '../../screens/home/home_screen.dart';

import '../../screens/profile/profile_screen.dart';
import '../../screens/profile/edit_profile_screen.dart';

import '../../screens/artwork/artwork_detail_screen.dart';
import '../../screens/artwork/edit_artwork_screen.dart';
import '../../screens/artwork/add_artwork_screen.dart';

import '../../screens/artist/artist_dashboard_screen.dart';
import '../../screens/artist/my_artworks_screen.dart';
import '../../screens/artist/sales_screen.dart';

import '../../screens/orders/checkout_screen.dart';
import '../../screens/orders/order_history_screen.dart';
import '../../screens/orders/purchased_screen.dart';

import '../../screens/favorites/favorites_screen.dart';

import '../../screens/cart/cart_screen.dart';

import '../../screens/admin/admin_dashboard_screen.dart';
import '../../screens/admin/orders_screen.dart';
import '../../screens/admin/users_screen.dart';
import '../../screens/admin/admin_analytics_screen.dart';

class AppRouter {
  static final Map<String, WidgetBuilder> routes = {
    "/home": (_) => const HomeScreen(),

    "/profile": (_) => const ProfileScreen(),

    "/edit-profile": (_) => const EditProfileScreen(),

    "/artwork-detail": (_) => const ArtworkDetailScreen(),

    "/edit-artwork": (_) => const EditArtworkScreen(),

    "/artist": (_) => const ArtistDashboardScreen(),

    "/my-artworks": (_) => const MyArtworksScreen(),

    "/add-artwork": (_) => const AddArtworkScreen(),

    "/checkout": (_) => const CheckoutScreen(),

    "/orders": (_) => const OrderHistoryScreen(),

    "/favorites": (_) => const FavoritesScreen(),

    "/cart": (_) => const CartScreen(),

    "/sales": (_) => const SalesScreen(),

    "/admin": (_) => const AdminDashboardScreen(),

    "/admin-orders": (_) => const OrdersScreen(),

    "/purchased": (_) => const PurchasedScreen(),

    "/users": (_) => const UsersScreen(),

    "/analytics": (_) => const AdminAnalyticsScreen(),
  };
}
