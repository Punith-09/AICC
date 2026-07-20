import 'package:flutter/material.dart';

import 'Widgets/analytics_card.dart';
import 'Widgets/candidate_card.dart';

class AIRecommendationScreen extends StatefulWidget {
  const AIRecommendationScreen({super.key});

  @override
  State<AIRecommendationScreen> createState() =>
      _AIRecommendationScreenState();
}

class _AIRecommendationScreenState extends State<AIRecommendationScreen> {
  int currentIndex = 2;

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
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF1F5A6A),
              Color(0xFF123B4A),
              Color(0xFF0B1F2A),
            ],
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
                      "Top Candidates",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(width: 10),

                    Container(
                      width: 42,
                      height: 42,
                      decoration: const BoxDecoration(
                        color: Colors.deepPurple,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        "4",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const Spacer(),

                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        "View All",
                        style: TextStyle(
                          color: Colors.deepPurpleAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const CandidateCard(
                  rank: 1,
                  name: "Aryan Malhotra",
                  role: "Lead Male",
                  age: "24-28 yrs",
                  matchScore: 98,
                  imageUrl: "https://i.pravatar.cc/300?img=12",
                  skills: [
                    "Method Acting",
                    "Stunts",
                    "Hindi",
                  ],
                ),

                const SizedBox(height: 18),

                const CandidateCard(
                  rank: 2,
                  name: "Ishani Sharma",
                  role: "Support Female",
                  age: "22-26 yrs",
                  matchScore: 92,
                  imageUrl: "https://i.pravatar.cc/300?img=32",
                  skills: [
                    "Dance",
                    "Singing",
                    "Tamil",
                  ],
                ),

                const SizedBox(height: 18),

                const CandidateCard(
                  rank: 3,
                  name: "Rohan Varma",
                  role: "Lead Male",
                  age: "25-30 yrs",
                  matchScore: 87,
                  imageUrl: "https://i.pravatar.cc/300?img=15",
                  skills: [
                    "Action",
                    "Martial Arts",
                    "Telugu",
                  ],
                ),

                const SizedBox(height: 18),

                const CandidateCard(
                  rank: 4,
                  name: "Sanya Gupta",
                  role: "Antagonist",
                  age: "28-35 yrs",
                  matchScore: 81,
                  imageUrl: "https://i.pravatar.cc/300?img=47",
                  skills: [
                    "Negative Role",
                    "Hindi",
                    "Drama",
                  ],
                ),

                const SizedBox(height: 45),

                const Divider(color: Colors.white24),

                const SizedBox(height: 25),

                Center(
                  child: Text(
                    "Processing 138 more\napplications using AI...",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.grey.shade400,
                      fontSize: 16,
                    ),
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
                      style: TextStyle(
                        color: Colors.deepPurpleAccent,
                      ),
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
        backgroundColor:Color(0xFF0B1F2A),
        onPressed: () {},
        child: const Icon(Icons.filter_alt_outlined,color: Colors.white70,),
      ),
    );
  }
}