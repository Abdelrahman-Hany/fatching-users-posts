import 'package:flutter/material.dart';
import 'package:sarmad/core/theme/app_palette.dart';
import 'package:sarmad/feature/post_screen/domain/entities/posts_entities.dart';

class PostCard extends StatelessWidget {
  final PostsEntities post;
  const PostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              post.title.toUpperCase(),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: AppPalette.textPrimary,
              ),
            ),
            const Divider(height: 20),
            Text(
              post.body,
              style: const TextStyle(
                fontSize: 14,
                color: AppPalette.textSecondary,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}