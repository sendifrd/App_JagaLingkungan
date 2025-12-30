import 'package:flutter/material.dart';
import '../../utils/navigation_helper.dart';

class EducationScreen extends StatelessWidget {
  const EducationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: NavigationHelper.buildBackToHomeButton(context),
        title: const Text("Education Hub"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Search
            TextField(
              decoration: InputDecoration(
                hintText: "Search articles, tips...",
                prefixIcon: const Icon(Icons.search),
                fillColor: Colors.grey[100],
                filled: true,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none),
                enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 20),

            // Chips
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _chip("All", true),
                  _chip("Articles", false),
                  _chip("Infographics", false),
                  _chip("Lifestyle Tips", false),
                ],
              ),
            ),
            const SizedBox(height: 25),

            // Grid
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 0.75,
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              children: [
                _eduItem("The Ultimate Guide to Composting", "8 min read",
                    "https://placehold.co/300x300/png?text=Dirt"),
                _eduItem("Plastic Waste by the Numbers", "Infographic",
                    "https://placehold.co/300x300/png?text=Plastic"),
                _eduItem("5 Swaps for a Zero-Waste Kitchen", "5 min read",
                    "https://placehold.co/300x300/png?text=Kitched"),
                _eduItem("How to Read Recycling Symbols", "4 min read",
                    "https://placehold.co/300x300/png?text=Recycle"),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _chip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF2E7D32) : Colors.grey[200],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(color: isSelected ? Colors.white : Colors.black87),
      ),
    );
  }

  Widget _eduItem(String title, String subtitle, String imgUrl) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              color: Colors.white,
              image: DecorationImage(
                  image: NetworkImage(imgUrl), fit: BoxFit.cover), // Mock
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(title,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            maxLines: 2,
            overflow: TextOverflow.ellipsis),
        const SizedBox(height: 5),
        Text(subtitle,
            style: TextStyle(
                color:
                    "Infographic" == subtitle ? Colors.green : Colors.grey[600],
                fontSize: 13)),
      ],
    );
  }
}
