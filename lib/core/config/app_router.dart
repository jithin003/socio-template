
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../features/auth/login_page.dart';
import '../../features/auth/public_page.dart';
import '../../features/auth/signup_page.dart';
import '../../features/dashboard/dashboard_page.dart';
import '../../features/settings/settings_page.dart'; 
import '../../features/real_estate/property_detail_page.dart';
import '../../features/shopping/product_detail_page.dart';
import '../../features/food/food_detail_page.dart';
import '../../features/social/social_detail_page.dart';
import '../../features/social/chat/chat_list_page.dart';
import '../../features/social/chat/chat_detail_page.dart';
import '../../features/food/food_search_page.dart';
import '../../features/food/cart_page.dart';
import '../../features/food/order_tracking_page.dart';
import '../../features/shopping/catalog_page.dart';
import '../../features/shopping/shopping_cart_page.dart';
import '../../features/shopping/wishlist_page.dart';
import '../../features/shopping/order_history_page.dart';
import '../../features/real_estate/leads_page.dart';
import '../../features/real_estate/tasks_page.dart';
import '../../features/real_estate/contacts_page.dart';
import '../../features/real_estate/real_estate_home.dart';
import '../../core/models/real_estate_model.dart';
import '../../core/models/product_model.dart';
import '../../core/models/post_model.dart';
import '../providers/auth_provider.dart';

class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    refreshListenable: _authProvider, 
    redirect: (context, state) {
      final auth = context.read<AuthProvider>();
      final isLoggedIn = auth.isAuthenticated;
      final isLoggingIn = state.uri.toString() == '/login';
      final isSigningUp = state.uri.toString() == '/signup';
      final isPublic = state.uri.toString() == '/';

      if (!isLoggedIn && !isLoggingIn && !isSigningUp && !isPublic) {
        return '/login';
      }

      if (isLoggedIn && (isLoggingIn || isSigningUp || isPublic)) {
        return '/dashboard';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const PublicPage(),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/signup',
        builder: (context, state) => const SignupPage(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardPage(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsPage(), 
      ),
      GoRoute(
        path: '/property-detail',
        builder: (context, state) {
           final property = state.extra as RealEstateModel;
           return PropertyDetailPage(property: property);
        },
      ),
      GoRoute(
        path: '/product-detail',
        builder: (context, state) {
           final product = state.extra as ProductModel;
           return ProductDetailPage(product: product);
        },
      ),
      GoRoute(
        path: '/food-detail',
        builder: (context, state) {
           final data = state.extra as Map<String, dynamic>;
           return FoodDetailPage(
             imageUrl: data['imageUrl'],
             name: data['name'],
             subtitle: data['subtitle'],
             rating: data['rating'],
           );
        },
      ),
      GoRoute(
        path: '/social-detail',
        builder: (context, state) {
           final post = state.extra as PostModel;
           return SocialDetailPage(post: post);
        },
      ),
      GoRoute(
        path: '/chat-list',
        builder: (context, state) => const ChatListPage(),
      ),
      GoRoute(
        path: '/chat-detail',
        builder: (context, state) {
          final userName = state.extra as String;
          return ChatDetailPage(userName: userName);
        },
      ),
      GoRoute(
        path: '/food-search',
        builder: (context, state) => const FoodSearchPage(),
      ),
      GoRoute(
        path: '/cart',
        builder: (context, state) => const CartPage(),
      ),
      GoRoute(
        path: '/tracking',
        builder: (context, state) => const OrderTrackingPage(),
      ),
      GoRoute(
        path: '/catalog',
        builder: (context, state) => const CatalogPage(),
      ),
      GoRoute(
        path: '/shopping-cart',
        builder: (context, state) => const ShoppingCartPage(),
      ),
      GoRoute(
        path: '/wishlist',
        builder: (context, state) => const WishlistPage(),
      ),
      GoRoute(
        path: '/orders',
        builder: (context, state) => const OrderHistoryPage(),
      ),
      GoRoute(
        path: '/leads',
        builder: (context, state) => const LeadsPage(),
      ),
      GoRoute(
        path: '/tasks',
        builder: (context, state) => const TasksPage(),
      ),
      GoRoute(
        path: '/contacts',
        builder: (context, state) => const ContactsPage(),
      ),
      GoRoute(
        path: '/listings',
        builder: (context, state) => const RealEstateHome(), // Reusing reuse RealEstateHome as the listings page
      ),
    ],
  );

  static AuthProvider? _authProvider;
  static void setAuthProvider(AuthProvider provider) {
    _authProvider = provider;
  }
}


