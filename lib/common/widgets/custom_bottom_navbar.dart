// import 'package:flutter/material.dart';
// import 'package:go_router/go_router.dart';
//
// import '../../core/constants/app_colors.dart';
//
// class CustomBottomNavbar extends StatelessWidget {
//   const CustomBottomNavbar({super.key});
//
//   int _currentIndex(String location) {
//     switch (location) {
//       case '/home':
//         return 0;
//       case '/explore':
//         return 1;
//       case '/post':
//         return 2;
//       case '/auditions':
//         return 3;
//       case '/profile':
//         return 4;
//       default:
//         return 0;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final location = GoRouterState.of(context).uri.toString();
//     final currentIndex = _currentIndex(location);
//
//     return Container(
//       height: 78,
//       decoration: const BoxDecoration(
//         color: AppColors.card,
//         borderRadius: BorderRadius.vertical(
//           top: Radius.circular(26),
//         ),
//       ),
//       child:
//       Row(
//         children: [
//           _NavItem(
//             icon: Icons.home_outlined,
//             label: 'Home',
//             selected: currentIndex == 0,
//             onTap: () => context.go('/home'),
//           ),
//
//           _NavItem(
//             icon: Icons.search,
//             label: 'Explore',
//             selected: currentIndex == 1,
//             onTap: () => context.go('/explore'),
//           ),
//
//
//
//           GestureDetector(
//             onTap: () => context.go('/post'),
//             child: Container(
//               width: 58,
//               height: 58,
//               margin: EdgeInsetsGeometry.only(bottom: 10),
//               decoration: BoxDecoration(
//                 color: AppColors.primary,
//                 shape: BoxShape.circle,
//
//                 boxShadow: [
//                   BoxShadow(
//                     color: AppColors.primary.withOpacity(.3),
//                     blurRadius: 12,
//                   ),
//                 ],
//               ),
//               child: const Icon(
//                 Icons.add,
//                 color: Colors.white,
//               ),
//             ),
//           ),
//
//           _NavItem(
//             icon: Icons.mic_none,
//             label: 'Auditions',
//             selected: currentIndex == 3,
//             onTap: () => context.go('/auditions'),
//           ),
//
//           _NavItem(
//             icon: Icons.person_outline,
//             label: 'Profile',
//             selected: currentIndex == 4,
//             onTap: () => context.go('/profile'),
//           ),
//         ],
//       )
//     );
//   }
// }
//
// class _NavItem extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final bool selected;
//   final VoidCallback onTap;
//
//   const _NavItem({
//     super.key,
//     required this.icon,
//     required this.label,
//     required this.selected,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Expanded(
//       child: InkWell(
//         onTap: onTap,
//         borderRadius: BorderRadius.circular(20),
//         child: Padding(
//           padding: const EdgeInsets.symmetric(vertical: 8),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               Icon(
//                 icon,
//                 size: 24,
//                 color: selected
//                     ? AppColors.primary
//                     : AppColors.hint,
//               ),
//
//               const SizedBox(height: 4),
//
//               Text(
//                 label,
//                 style: TextStyle(
//                   fontSize: 11,
//                   fontWeight: selected
//                       ? FontWeight.w600
//                       : FontWeight.w400,
//                   color: selected
//                       ? AppColors.primary
//                       : AppColors.hint,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }






import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../core/constants/app_colors.dart';

class CustomBottomNavbar extends StatelessWidget {
  const CustomBottomNavbar({super.key});

  int _currentIndex(String location) {
    switch (location) {
      case '/home':
        return 0;
      case '/explore':
        return 1;
      case '/post':
        return 2;
      case '/auditions':
        return 3;
      case '/profile':
        return 4;
      default:
        return 0;
    }
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final currentIndex = _currentIndex(location);

    return SizedBox(
      height: 95,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [

          /// Bottom Bar
          Positioned(
            bottom: 2,
            left: 0,
            right: 0,
            child: Container(
              height: 72,
              decoration: const BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Expanded(
                    child: _NavItem(
                      icon: Icons.home_outlined,
                      label: "Home",
                      selected: currentIndex == 0,
                      onTap: () => context.go('/home'),
                    ),
                  ),

                  Expanded(
                    child: _NavItem(
                      icon: Icons.search,
                      label: "Explore",
                      selected: currentIndex == 1,
                      onTap: () => context.go('/explore'),
                    ),
                  ),

                  /// Empty space for floating button
                  const SizedBox(width: 70),

                  Expanded(
                    child: _NavItem(
                      icon: Icons.mic_none,
                      label: "Auditions",
                      selected: currentIndex == 3,
                      onTap: () => context.go('/auditions'),
                    ),
                  ),

                  Expanded(
                    child: _NavItem(
                      icon: Icons.person_outline,
                      label: "Profile",
                      selected: currentIndex == 4,
                      onTap: () => context.go('/profile'),
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// Floating + Button
          // Positioned(
          //   top: -5,
          //   child: GestureDetector(
          //     onTap: () => context.go('/post'),
          //     child: Container(
          //       width: 58,
          //       height: 58,
          //       decoration: BoxDecoration(
          //         color: AppColors.primary,
          //         shape: BoxShape.circle,
          //         border: Border.all(
          //           color: AppColors.primary,
          //           width: 5,
          //         ),
          //         boxShadow: [
          //           BoxShadow(
          //             color: AppColors.primary.withOpacity(0.6),
          //             blurRadius: 18,
          //             spreadRadius: 2,
          //           ),
          //         ],
          //       ),
          //       child: const Icon(
          //         Icons.add,
          //         size: 34,
          //         color: Colors.white,
          //       ),
          //     ),
          //   ),
          // ),

          /// Floating + Button
          Positioned(
            top: -5,
            child: GestureDetector(
              onTap: () => context.go('/post'),
              child: Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,

                  // Gradient
                  gradient: const LinearGradient(
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                    colors: [
                      AppColors.primary,
                      AppColors.secondary,
                    ],
                  ),

                  border: Border.all(
                    color: Colors.white.withOpacity(0.2),
                    width: 2,
                  ),

                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.6),
                      blurRadius: 18,
                      spreadRadius: 2,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.add,
                  size: 34,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Icon(
              icon,
              size: 24,
              color: selected
                  ? AppColors.primary
                  : AppColors.hint,
            ),

            const SizedBox(height: 4),

            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: selected
                    ? AppColors.primary
                    : AppColors.hint,
              ),
            ),
          ],
        ),
      ),
    );
  }
}