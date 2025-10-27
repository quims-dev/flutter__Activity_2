import 'package:flutter/material.dart';

class EdgeInsetsExamplePage extends StatelessWidget {
  const EdgeInsetsExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Quimbo_Activity 2'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        elevation: 2,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'EdgeInsets in Flutter',
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Different types of EdgeInsets: EdgeInsets.all, EdgeInsets.only, EdgeInsets.fromLTRB, and EdgeInsets.symmetric.',
            style: TextStyle(fontSize: 16, color: Colors.black54),
          ),
          const SizedBox(height: 20),

          // EdgeInsets.all
          _buildExampleCard(
            icon: Icons.crop_square_rounded,
            title: 'EdgeInsets.all(20)',
            description: 'Applies equal padding (20) on all sides.',
            color: Colors.blue[100],
            padding: const EdgeInsets.all(20),
          ),

          // EdgeInsets.only
          _buildExampleCard(
            icon: Icons.arrow_circle_left_outlined,
            title: 'EdgeInsets.only(left: 30, top: 10)',
            description: 'Padding only on the left and top sides.',
            color: Colors.green[100],
            padding: const EdgeInsets.only(left: 30, top: 10),
          ),

          // EdgeInsets.fromLTRB
          _buildExampleCard(
            icon: Icons.border_style,
            title: 'EdgeInsets.fromLTRB(10, 20, 30, 40)',
            description:
                'Padding: Left 10, Top 20, Right 30, Bottom 40 — custom per side.',
            color: Colors.purple[100],
            padding: const EdgeInsets.fromLTRB(10, 20, 30, 40),
          ),

          // EdgeInsets.symmetric
          _buildExampleCard(
            icon: Icons.horizontal_split_outlined,
            title: 'EdgeInsets.symmetric(horizontal: 25, vertical: 15)',
            description:
                'Symmetric padding: 25 horizontally and 15 vertically.',
            color: Colors.orange[100],
            padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
          ),
        ],
      ),
    );
  }

  Widget _buildExampleCard({
    required IconData icon,
    required String title,
    required String description,
    required Color? color,
    required EdgeInsets padding,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 4,
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: color,
                  child: Icon(icon, color: Colors.black87),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: padding,
              child: const Text(
                'This box uses the padding above 👆',
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 12),

            Text(
              description,
              style: const TextStyle(fontSize: 15, color: Colors.black87),
            ),
          ],
        ),
      ),
    );
  }
}
