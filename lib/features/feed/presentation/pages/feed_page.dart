import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:test_app/features/feed/domain/entities/post_entity.dart';
import 'package:test_app/features/feed/presentation/cubit/feed_cubit.dart';
import 'package:test_app/features/feed/presentation/cubit/feed_state.dart';
import 'package:test_app/core/di/service_locator.dart';
import 'package:test_app/features/feed/domain/repositories/feed_repository.dart';
import 'package:test_app/features/feed/presentation/widgets/build_top_item.dart';
import 'package:test_app/features/feed/presentation/widgets/feed_bottom_navigation_bar.dart';
import 'package:test_app/features/feed/presentation/widgets/feed_post_card.dart';
import 'package:test_app/features/feed/presentation/widgets/story_section.dart';

class FeedPage extends StatelessWidget {
  const FeedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocProvider(
          create: (_) {
            initLocator();
            return FeedCubit(sl<FeedRepository>())
              ..fetchPosts()
              ..fetchUsers();
          },
          child: Stack(
            children: [
              CustomScrollView(
                slivers: [
                  SliverAppBar(
                    backgroundColor: const Color(0xFF222222),
                    expandedHeight: 256.0,
                    pinned: true,
                    floating: true,
                    elevation: 0,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        bottom: Radius.circular(42),
                      ),
                    ),
                    flexibleSpace: FlexibleSpaceBar(
                      background: Column(
                        children: [
                          const SizedBox(height: 40),
                          BuildTopItem(),
                          const SizedBox(height: 20),
                          const StorySection(),
                        ],
                      ),
                    ),
                  ),
                  BlocBuilder<FeedCubit, FeedState>(
                    builder: (context, state) {
                      if (state is FeedLoading) {
                        return const SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(child: CircularProgressIndicator()),
                        );
                      } else if (state is FeedLoaded) {
                        final uiPosts = _mapToUiPosts();
                        return SliverPadding(
                          padding: const EdgeInsets.fromLTRB(16, 16, 16, 140),
                          sliver: SliverList(
                            delegate: SliverChildBuilderDelegate((
                              context,
                              index,
                            ) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 14),
                                child: FeedPostCard(post: uiPosts[index]),
                              );
                            }, childCount: 3),
                          ),
                        );
                      } else if (state is FeedError) {
                        return SliverFillRemaining(
                          hasScrollBody: false,
                          child: Center(child: Text(state.message)),
                        );
                      }
                      return const SliverFillRemaining(
                        hasScrollBody: false,
                        child: SizedBox.shrink(),
                      );
                    },
                  ),
                ],
              ),
              const Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: FeedBottomNavigationBar(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<PostEntity> _mapToUiPosts() {
    return [
      PostEntity(
        userName: 'Jemma Ray',
        userImage: 'https://picsum.photos/id/1011/200/200',
        timeAgo: '19 hour ago',
        postImages: [
          'https://picsum.photos/id/1015/400/600',
          'https://picsum.photos/id/1016/400/600',
          'https://picsum.photos/id/1018/400/600',
        ],
        likes: '4.2k',
        comments: '273',
      ),
      PostEntity(
        userName: 'Eric Ray',
        userImage: 'https://picsum.photos/id/1025/200/200',
        timeAgo: '21 hour ago',
        postImages: [
          'https://picsum.photos/id/1020/400/600',
          'https://picsum.photos/id/1021/400/600',
        ],
        likes: '3.1k',
        comments: '150',
      ),
      PostEntity(
        userName: 'Jung Taekwoon',
        userImage: 'https://picsum.photos/id/1027/200/200',
        timeAgo: '2 hour ago',
        postImages: [
          'https://picsum.photos/id/1020/400/600',
          'https://picsum.photos/id/1015/400/600',
        ],
        likes: '1.9k',
        comments: '89',
      ),
    ];
  }
}
