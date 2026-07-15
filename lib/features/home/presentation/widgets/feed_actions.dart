import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

class FeedActions extends StatelessWidget {
  const FeedActions({super.key});

  @override
  Widget build(BuildContext context) {
    return
      Container(
        padding: const EdgeInsets.only(left: 16,top: 0,right: 16,bottom: 0),
        child: Row(
          children: [
            const Icon(
              LucideIcons.heart,
              size: 28,
            ),

            const SizedBox(width: 18),

            const Icon(
              LucideIcons.messageCircle,
              size: 28,
            ),

            const SizedBox(width: 18),

            const Icon(
              LucideIcons.send,
              size: 28,
            ),

            const Spacer(),

            const Icon(
              LucideIcons.bookmark,
              size: 28,
            ),
          ],
        ) ,
      );

  }
}