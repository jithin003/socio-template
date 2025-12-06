import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../../core/services/config_service.dart';
import '../../core/config/app_config.dart';
import '../../core/theme/theme_provider.dart';
import '../social/social_home.dart';
import '../social/people_page.dart';
import '../social/reels_page.dart';
import '../social/create_post_page.dart';
import '../shopping/shopping_home.dart';
import '../shopping/catalog_page.dart';
import '../shopping/shopping_cart_page.dart';
import '../shopping/wishlist_page.dart';
import '../shopping/order_history_page.dart';
import '../real_estate/real_estate_dashboard.dart';
import '../real_estate/leads_page.dart';
import '../real_estate/tasks_page.dart';
import '../food/food_home.dart';
import '../food/food_search_page.dart';
import '../food/order_tracking_page.dart';
import '../real_estate/real_estate_home.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final configService = context.watch<ConfigService>();
    final themeProvider = context.watch<ThemeProvider>();
    final appMode = configService.config.appMode;

    return Scaffold(
      appBar: AppBar(
        title: Text(configService.config.appName),
        centerTitle: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () => themeProvider.toggleTheme(),
          ),
          if (appMode == AppMode.social) 
             IconButton(
               icon: const Icon(Icons.chat_bubble_outline),
               onPressed: () => context.push('/chat-list'),
             ),
          if (appMode == AppMode.food)
             IconButton(
               icon: const Icon(Icons.shopping_cart_outlined),
               onPressed: () => context.push('/cart'),
             ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: _buildBody(appMode),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            top: BorderSide(
              color: themeProvider.isDarkMode ? Colors.grey[900]! : Colors.grey[300]!,
              width: 0.5,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: _getDestinations(appMode),
          elevation: 0,
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          height: 60,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysHide,
        ),
      ),
    );
  }

  Widget _buildBody(AppMode mode) {
    // Specialized Handling for Social Mode
    if (mode == AppMode.social) {
       switch (_selectedIndex) {
         case 0: return const SocialHome();
         case 1: return const PeoplePage();
         case 2: return const CreatePostPage();
         case 3: return const ReelsPage();
         default: break; // Fallthrough
       }
    } else {
       // Only Home (0) is implemented for others currently
       if (_selectedIndex == 0) {
          switch (mode) {
             case AppMode.shopping: return const ShoppingHome();
             case AppMode.food: return const FoodHome();
             case AppMode.realEstate: return const RealEstateDashboard(); // Dashboard as home
             default: break;
          }
       }
       if (mode == AppMode.shopping) {
          switch (_selectedIndex) {
             case 1: return const CatalogPage(); // Catalog
             case 2: return const ShoppingCartPage(); // Cart
             case 3: return const WishlistPage(); // Wishlist
             case 4: return const OrderHistoryPage(); // Profile -> Orders (placeholder for full profile)
             default: break;
          }
       }
       if (mode == AppMode.food) {
          switch (_selectedIndex) {
             case 1: return const FoodSearchPage(); // Map/Pickup
             case 2: return const OrderTrackingPage(); // Orders
             // 3: Account (Profile)
             default: break;
          }
       }
       if (mode == AppMode.realEstate) {
          switch (_selectedIndex) {
             case 1: return const RealEstateHome(); // Listings (Search)
             case 2: return const LeadsPage(); // Leads
             case 3: return const TasksPage(); // Tasks
             // 4: Profile
             default: break;
          }
       }
    }
    
    // Placeholder for unimplemented tabs
    return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              (_getDestinations(mode)[_selectedIndex].icon as Icon).icon,
              size: 64, 
              color: Colors.grey
            ),
            const SizedBox(height: 16),
            Text(
              '${_getDestinations(mode)[_selectedIndex].label} Feature',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 8),
            const Text('Coming Soon in Phase 3'),
          ],
        ),
      );
  }

  List<NavigationDestination> _getDestinations(AppMode mode) {
    switch (mode) {
      case AppMode.social:
        return const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Feed'),
          NavigationDestination(icon: Icon(Icons.people_outlined), selectedIcon: Icon(Icons.people), label: 'People'),
          NavigationDestination(icon: Icon(Icons.add_box_outlined), label: 'Create'),
          NavigationDestination(icon: Icon(Icons.movie_outlined), selectedIcon: Icon(Icons.movie), label: 'Reels'),
          NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
        ];
      case AppMode.shopping:
        return const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.grid_view), label: 'Catalog'),
          NavigationDestination(icon: Icon(Icons.shopping_cart_outlined), selectedIcon: Icon(Icons.shopping_cart), label: 'Cart'),
          NavigationDestination(icon: Icon(Icons.favorite_border), label: 'Wishlist'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ];
      case AppMode.food:
        return const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Delivery'),
          NavigationDestination(icon: Icon(Icons.map_outlined), label: 'Pickup'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'Orders'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Account'),
        ];
      case AppMode.realEstate:
        return const [
          NavigationDestination(icon: Icon(Icons.search), label: 'Explore'),
          NavigationDestination(icon: Icon(Icons.favorite_border), selectedIcon: Icon(Icons.favorite), label: 'Saved'),
          NavigationDestination(icon: Icon(Icons.message_outlined), label: 'Inbox'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profile'),
        ];
    }
  }
}
