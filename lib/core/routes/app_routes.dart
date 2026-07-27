import 'package:aicc/features/apply_job/presentation/apply_screen.dart';
import 'package:aicc/features/artist_profile/presentation/artist_profile_screen.dart';
import 'package:aicc/features/auditions/audition_details.dart';
import 'package:aicc/features/auth/presentation/signup_screen.dart';
import 'package:aicc/features/creator_profile/presentation/creator_profile_screen.dart';
import 'package:aicc/features/explore/presentation/explore_screen.dart';
import 'package:aicc/features/home/presentation/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../common/widgets/custom_bottom_navbar.dart';
import '../../features/Messages/chat_screen.dart';
import '../../features/auditions/auditions_screen.dart';
import '../../features/auth/presentation/login_screen.dart';
import '../../features/auth/presentation/welcome_Screen.dart';
import '../../features/notifications/activity.dart';
import '../../features/post/post_screen.dart';
import '../constants/app_colors.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/welcome',

  routes: [
    GoRoute(path: '/welcome', builder: (context, state) => WelcomeScreen()),

    GoRoute(path: '/login', builder: (context, state) => Login()),
    GoRoute(path: '/signup', builder: (context, state) => SignUpWizardPage()),

    GoRoute(path: '/chat',builder: (context,state)=> ChatScreen()),
    GoRoute(path: '/auditionDetails',builder: (context,state)=> AuditionDetails()),
    GoRoute(path: '/applyScreen',builder: (context,state)=> ApplyScreen()),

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

        // GoRoute(
        //     path: '/menu',
        //     builder: (context, state) => const MenuScreen()
        // ),
        // GoRoute(
        //   path: '/settlements',
        //   builder: (context, state) => const SettlementScreen(),
        // ),
        GoRoute(
          path: '/artistProfile',
          builder: (context, state) => const ArtistProfileScreen(),
        ),
        GoRoute(
          path: '/creatorProfile',
          builder: (context, state) => const CreatorProfileScreen(),
        ),
      ],
    ),
  ],
);

class MainScreen extends StatelessWidget {
  final Widget child;

  const MainScreen({super.key, required this.child});

  // int _getIndex(String location) {
  //   if (location == '/home') return 0;
  //   if (location == '/explore') return 1;
  //   if (location == '/post') return 2;
  //   if (location == '/auditions') return 3;
  //   if (location == '/artistProfile') return 3;
  //   return 0;
  // }

  @override
  Widget build(BuildContext context) {
    final String location = GoRouterState.of(context).uri.toString();

    return Scaffold(
      extendBody: true,
      body: child,

      bottomNavigationBar:  const CustomBottomNavbar(),

    );
  }
}
