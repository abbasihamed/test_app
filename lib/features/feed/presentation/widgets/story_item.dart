import 'package:flutter/material.dart';
import 'package:test_app/features/feed/presentation/widgets/profile_item.dart';

class StoryItem extends StatelessWidget {
  final bool isAdd;
  final String? name;
  final String? imageUrl;

  const StoryItem({super.key, this.isAdd = false, this.name, this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        children: [
          ProfileItem(isAdd: isAdd, imageUrl: imageUrl, innerRadius: 28),
          const SizedBox(height: 8),
          Text(
            isAdd ? 'Add Story' : name ?? '',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w500,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
