import 'package:flutter/material.dart';

class VisualGalleryScreen extends StatelessWidget {
  const VisualGalleryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Visual Suggestions"),
          bottom: const TabBar(tabs: [
            Tab(text: "Memes"),
            Tab(text: "Selfies"),
            Tab(text: "Filters"),
          ]),
        ),
        body: TabBarView(children: [
          _grid(),
          _grid(),
          _grid(),
        ]),
      ),
    );
  }

  Widget _grid() => GridView.builder(
        padding: const EdgeInsets.all(12),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 8,
          mainAxisSpacing: 8,
        ),
        itemBuilder: (_, __) => Container(
          color: const Color(0xFFEAEAEA),
        ),
        itemCount: 12,
      );
}
