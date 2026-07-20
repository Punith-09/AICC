import 'package:aicc/core/constants/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,

      child:
      Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/images/coverPic.png",
              fit: BoxFit.cover,
              alignment: Alignment.centerRight,
            ),
          ),

          // Darken the entire image slightly
          Positioned.fill(
            child: Container(
              color: Colors.black.withOpacity(0.18),
            ),
          ),

          // Bottom fade into app background
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.transparent,
                    AppColors.background.withOpacity(.15),
                    AppColors.background.withOpacity(.45),
                    AppColors.background.withOpacity(.75),
                    AppColors.background,
                  ],
                  stops: const [
                    0.0,
                    0.35,
                    0.55,
                    0.72,
                    0.88,
                    1.0,
                  ],
                ),
              ),
            ),
          ),

          // Side vignette (makes edges blend nicely)
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    AppColors.background.withOpacity(.45),
                    Colors.transparent,
                    Colors.transparent,
                    AppColors.background.withOpacity(.25),
                  ],
                ),
              ),
            ),
          ),
          // Top buttons
          Positioned(
            top: 18,
            left: 16,
            child: _CircleButton(
              icon: LucideIcons.chevronLeft,
              onTap: () => context.go("/home"),
            ),
          ),

          Positioned(
            top: 18,
            right: 16,
            child: _CircleButton(
              icon: LucideIcons.ellipsisVertical,
              onTap: () {
                // TODO: Show menu
              },
            ),
          ),
        ],
      )
    );
  }
}

class _CircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _CircleButton({
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(40),
      onTap: onTap,
      child: Container(
        width: 46,
        height: 46,
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(.35),
          shape: BoxShape.circle,
          border: Border.all(
            color: Colors.white.withOpacity(.08),
          ),
        ),
        child: Icon(
          icon,
          color: AppColors.white,
          size: 24,
        ),
      ),
    );
  }
}
