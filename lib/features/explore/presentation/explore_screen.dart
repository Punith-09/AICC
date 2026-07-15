import 'package:aicc/features/explore/presentation/widgets/category_chips.dart';
import 'package:aicc/features/explore/presentation/widgets/explore_appbar.dart';
import 'package:aicc/features/explore/presentation/widgets/explore_search_bar.dart';
import 'package:aicc/features/explore/presentation/widgets/section_header.dart';
import 'package:aicc/features/explore/presentation/widgets/talent_grid.dart';
import 'package:flutter/material.dart';

import '../../../common/widgets/app_background.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            child: Column(
              children: [
                ExploreAppbar(),
                const SizedBox(height: 20),

                ExploreSearchBar(),

                const SizedBox(height: 20),

                CategoryChips(),

                const SizedBox(height: 24),

                SectionHeader(),

                SizedBox(height: 20),

                const Expanded(
                  child: TalentGrid(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
