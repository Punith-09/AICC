import 'package:aicc/features/explore/presentation/explore_screen.dart';
import 'package:aicc/features/home/presentation/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../common/widgets/custom_bottom_navbar.dart';
import '../constants/app_colors.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/home',

  routes: [
    // GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),

    // GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    ShellRoute(
      builder: (context, state, child) {
        return MainScreen(child: child);
      },

      routes: [
        GoRoute(path: '/home', builder: (context, state) => const HomeScreen()),
        GoRoute(
          path: '/explore',
          builder: (context, state) => const ExploreScreen(),
        ),
        // GoRoute(
        //     path: '/menu',
        //     builder: (context, state) => const MenuScreen()
        // ),
        // GoRoute(
        //   path: '/settlements',
        //   builder: (context, state) => const SettlementScreen(),
        // ),
        // GoRoute(
        //   path: '/editProfile',
        //   builder: (context, state) => const StoreDetailsScreen(),
        // ),
      ],
    ),
  ],
);

class MainScreen extends StatelessWidget {
  final Widget child;

  const MainScreen({super.key, required this.child});

  int _getIndex(String location) {
    if (location == '/home') return 0;
    if (location == '/explore') return 1;
    if (location == '/post') return 2;
    if (location == '/auditions') return 3;
    if (location == '/profile') return 3;
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();

    return Scaffold(
      body: child,

      bottomNavigationBar:  const CustomBottomNavbar(),
      // BottomNavigationBar(
      //   backgroundColor: AppColors.card,
      //
      //   currentIndex: _getIndex(location),
      //
      //   onTap: (index) {
      //     switch (index) {
      //       case 0:
      //         context.go('/home');
      //         break;
      //
      //       case 1:
      //         context.go('/explore');
      //         break;
      //
      //       case 2:
      //         context.go('/post');
      //         break;
      //
      //       case 3:
      //         context.go('/auditions');
      //         break;
      //       case 4:
      //         context.go('/profile');
      //         break;
      //     }
      //   },
      //
      //   type: BottomNavigationBarType.fixed,
      //
      //   selectedItemColor: AppColors.primary,
      //   unselectedItemColor: AppColors.hint,
      //
      //   items: const [
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.home_outlined),
      //       label: 'Home',
      //     ),
      //
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.search_rounded),
      //       label: 'Explore',
      //     ),
      //
      //     BottomNavigationBarItem(
      //         icon: Icon(Icons.add),
      //         label: 'Post'
      //     ),
      //
      //     BottomNavigationBarItem(
      //         icon: Icon(Icons.mic),
      //         label: 'Auditions'
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.person_2_outlined),
      //       label: 'Profile',
      //     ),
      //   ],
      // ),
    );
  }
}
