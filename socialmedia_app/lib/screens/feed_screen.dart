import 'package:flutter/material.dart';
import '../widgets/post_card.dart';
import '../widgets/add_post_sheet.dart';
import '../screens/profile_screen.dart';
import '../widgets/post_card.dart';
import '../widgets/add_post_sheet.dart';

class FeedScreen extends StatelessWidget {
  const FeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // 1. The Interactive Header
          SliverAppBar(
            expandedHeight: 180.0,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text(
                "Greenwood Hills",
                style: TextStyle(
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  // A cozy background image (placeholder)
                  Image.network(
                    'https://images.unsplash.com/photo-1500382017468-9049fed747ef?auto=format&fit=crop&w=800&q=80',
                    fit: BoxFit.cover,
                  ),
                  // Subtle gradient so the title is always readable
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.white.withOpacity(0.8),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.search, color: Colors.black87),
                onPressed: () {},
              ),
            ],
          ),

          // 2. Horizontal Category Filter
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    _buildFilterChip("All Items", true),
                    _buildFilterChip("🛠️ Tools", false),
                    _buildFilterChip("🌿 Garden", false),
                    _buildFilterChip("☕ Meetups", false),
                    _buildFilterChip("🐶 Pets", false),
                  ],
                ),
              ),
            ),
          ),

          // 3. The Main Feed List
          SliverPadding(
            padding: const EdgeInsets.only(bottom: 100), // Space for FAB
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                    (context, index) {
                  // This repeats your PostCard widget
                  return const PostCard();
                },
                childCount: 8, // Represents 8 neighbor posts
              ),
            ),
          ),
        ],
      ),

      // 4. The Action Button to open the Post Sheet
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF00695C),
        icon: const Icon(Icons.add_circle_outline, color: Colors.white),
        label: const Text("Share Something", style: TextStyle(color: Colors.white)),
        onPressed: () {
          // This calls the bottom sheet we created earlier
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => const AddPostSheet(),
          );
        },
      ),
    );
  }

  // Helper widget for the filter buttons
  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF00695C) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isSelected ? const Color(0xFF00695C) : Colors.grey[300]!,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
        ),
      ),
    );
  }
}