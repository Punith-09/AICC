import 'package:aicc/features/auditions/auditions_screen.dart';
import 'package:aicc/features/auth/presentation/login_screen.dart';
import 'package:aicc/features/auth/presentation/welcome_Screen.dart';
import 'package:aicc/features/explore/presentation/explore_screen.dart';
import 'package:aicc/features/home/presentation/home_screen.dart';
import 'package:aicc/features/notifications/activity.dart';
import 'package:aicc/features/post/post_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../common/widgets/custom_bottom_navbar.dart';
import '../../features/Messages/chat_screen.dart';
import '../constants/app_colors.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/welcome',

  routes: [
    GoRoute(path: '/welcome', builder: (context, state) => WelcomeScreen()),

    GoRoute(path: '/login', builder: (context, state) => Login()),
    GoRoute(path: '/chat',builder: (context,state)=> ChatScreen()),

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
        GoRoute(
          path: '/post',
          builder: (context, state) => const PostScreen(),
        ),
        GoRoute(
          path: '/auditions',
          builder: (context, state) => const AIRecommendationScreen(),
        ),
        GoRoute(
          path: '/activity',
          builder: (context, state) => const ActivityScreen()
        ),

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
    );
  }
}
