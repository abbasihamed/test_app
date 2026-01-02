import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/features/feed/presentation/cubit/feed_cubit.dart';
import 'package:test_app/features/feed/presentation/cubit/feed_state.dart';
import 'package:test_app/features/feed/presentation/widgets/story_item.dart';

class StorySection extends StatelessWidget {
  const StorySection({super.key});

  @override
  Widget build(BuildContext context) {
    final images = [
      'https://picsum.photos/id/1011/200/200',
      'https://picsum.photos/id/1025/200/200',
      'https://picsum.photos/id/1027/200/200',
    ];
    return SizedBox(
      height: 120,
      child: BlocBuilder<FeedCubit, FeedState>(
        builder: (context, state) {
          final cubit = context.read<FeedCubit>();
          final users = cubit.users;
          final count = users.length >= 3 ? 3 : users.length;
          return ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              StoryItem(isAdd: true),
              for (int i = 0; i < count; i++)
                StoryItem(name: users[i].name, imageUrl: images[i]),
            ],
          );
        },
      ),
    );
  }
}
