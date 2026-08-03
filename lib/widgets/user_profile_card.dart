import 'package:flutter/material.dart';

class UserProfileCard extends StatefulWidget {
  final String name;
  final String email;
  final String? avatarUrl;
  final int postsCount;
  final int followersCount;
  final int followingCount;

  const UserProfileCard({
    super.key,
    required this.name,
    required this.email,
    this.avatarUrl,
    required this.postsCount,
    required this.followersCount,
    required this.followingCount,
  });

  @override
  State<UserProfileCard> createState() => _UserProfileCardState();
}

class _UserProfileCardState extends State<UserProfileCard> {
  // เก็บสถานะว่าโหลดรูปจาก Network ไม่สำเร็จหรือไม่ เพื่อ fallback กลับไปแสดงตัวอักษรย่อ
  bool _avatarLoadFailed = false;

  @override
  void didUpdateWidget(covariant UserProfileCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.avatarUrl != widget.avatarUrl) {
      _avatarLoadFailed = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    // Accessing theme data for Material 3 colors and typography
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final showImage = widget.avatarUrl != null && !_avatarLoadFailed;

    return Card(
      // Material 3 default elevation (usually 1 for Surface containers)
      elevation: 1,
      // Card uses surface container by default in M3
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // 1. Circular Avatar with initials fallback
            CircleAvatar(
              radius: 32,
              backgroundColor: colorScheme.primaryContainer,
              backgroundImage: showImage ? NetworkImage(widget.avatarUrl!) : null,
              onBackgroundImageError: showImage
                  ? (exception, stackTrace) {
                      setState(() {
                        _avatarLoadFailed = true;
                      });
                    }
                  : null,
              child: !showImage
                  ? Text(
                      widget.name.isNotEmpty ? widget.name[0].toUpperCase() : '?',
                      style: textTheme.titleLarge?.copyWith(
                        color: colorScheme.onPrimaryContainer,
                      ),
                    )
                  : null,
            ),
            const SizedBox(height: 8),

            // 2. Username
            Text(
              widget.name,
              style: textTheme.titleLarge?.copyWith(
                color: colorScheme.onSurface,
              ),
            ),

            // 3. Email
            Text(
              widget.email,
              style: textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 16),

            // 5. Stats Row (Posts, Followers, Following)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildStatItem(context, 'Posts', widget.postsCount),
                _buildStatItem(context, 'Followers', widget.followersCount),
                _buildStatItem(context, 'Following', widget.followingCount),
              ],
            ),
            const SizedBox(height: 16),

            // 4. Action Buttons
            Row(
              children: [
                Expanded(
                  child: FilledButton(
                    onPressed: () {},
                    child: const Text('Follow'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {},
                    child: const Text('Message'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to build individual stat columns
  Widget _buildStatItem(BuildContext context, String label, int count) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      children: [
        Text(
          count.toString(),
          style: textTheme.titleMedium?.copyWith(
            color: colorScheme.onSurface,
          ),
        ),
        Text(
          label,
          style: textTheme.labelMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
