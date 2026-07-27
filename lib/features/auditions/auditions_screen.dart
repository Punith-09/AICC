import 'package:aicc/features/auditions/Widgets/audition_cards.dart';
import 'package:aicc/features/auditions/Widgets/audition_chips.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'Widgets/analytics_card.dart';
import 'Widgets/audition_search_bar.dart';
import 'Widgets/new_audition_card.dart';

class AIRecommendationScreen extends StatefulWidget {
  const AIRecommendationScreen({super.key});

  @override
  State<AIRecommendationScreen> createState() => _AIRecommendationScreenState();
}

class _AIRecommendationScreenState extends State<AIRecommendationScreen> {
  int currentIndex = 2;
  int selectedCategory = 0;

  final categories = ["All", "Films", "Ads", "TV Shows", "Dancer Role"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Colors.transparent,

      appBar: AppBar(
        backgroundColor: const Color(0xFF1F5A6A),
        elevation: 0,
        centerTitle: true,
        leading: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
        title: const Text(
          "AI Recommendations",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1F5A6A), Color(0xFF123B4A), Color(0xFF0B1F2A)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Analytics Card
                const AnalyticsCard(),
                const SizedBox(height: 28),

                Row(
                  children: [
                    const Text(
                      "Live Casting Auditions",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(width: 10),

                  ],
                ),
                SizedBox(height: 10),

                AuditionChips(
                  categories: categories,
                  selectedIndex: selectedCategory,
                  onSelected: (index) {
                    setState(() {
                      selectedCategory = index;
                    });
                  },
                ),

                SizedBox(height: 20),
                AuditionSearchBar(
                  onChanged: (value) {},
                ),

                const SizedBox(height: 20),
                //
                NewAuditionCard(onPressed: (){context.go("/post");}),

                const SizedBox(height: 20),

                AuditionCards(),



                const SizedBox(height: 45),

                const Divider(color: Colors.white24),

                const SizedBox(height: 25),

                Center(
                  child: Text(
                    "Processing 138 more\napplications using AI...",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey.shade400, fontSize: 16),
                  ),
                ),

                const SizedBox(height: 22),

                Center(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.deepPurpleAccent),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 34,
                        vertical: 14,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(28),
                      ),
                    ),
                    onPressed: () {},
                    child: const Text(
                      "Load More Results",
                      style: TextStyle(color: Colors.deepPurpleAccent),
                    ),
                  ),
                ),

                //const SizedBox(height: 90),
              ],
            ),
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        elevation: 8,
        backgroundColor: Color(0xFF0B1F2A),
        onPressed: () {},
        child: const Icon(Icons.filter_alt_outlined, color: Colors.white70),
      ),
    );
  }
}
