import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:test_app/config/assets/svg_assets.dart';
import 'package:test_app/core/utils/svg_color.dart';
import 'package:test_app/features/feed/domain/entities/post_entity.dart';
import 'package:test_app/features/feed/presentation/widgets/profile_item.dart';

class FeedPostCard extends StatelessWidget {
  final PostEntity post;
  const FeedPostCard({super.key, required this.post});

  @override
  Widget build(BuildContext context) {
    final pageController = PageController();
    final currentPage = ValueNotifier<int>(0);

    pageController.addListener(() {
      if (pageController.page!.round() != currentPage.value) {
        currentPage.value = pageController.page!.round();
      }
    });

    return Column(
      children: [
        SizedBox(
          height: 410,
          child: Stack(
            children: [
              PageView.builder(
                controller: pageController,
                itemCount: post.postImages.length,
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(39),
                      image: DecorationImage(
                        image: NetworkImage(post.postImages[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  );
                },
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 30,
                  right: 30,
                  top: 20,
                  bottom: 50,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _PostHeader(
                      userName: post.userName,
                      userImage: post.userImage,
                      timeAgo: post.timeAgo,
                    ),
                    _PostActions(
                      likes: post.likes,
                      comments: post.comments,
                      images: post.postImages,
                      currentPage: currentPage,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        _CommentSection(comments: post.comments),
      ],
    );
  }
}

class _PostHeader extends StatelessWidget {
  final String userName;
  final String userImage;
  final String timeAgo;

  const _PostHeader({
    required this.userName,
    required this.userImage,
    required this.timeAgo,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            ProfileItem(
              width: 59,
              height: 59,
              radius: 23,
              imageUrl: userImage,
              innerRadius: 18,
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  userName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 18,
                  ),
                ),
                Text(
                  timeAgo,
                  style: const TextStyle(
                    color: Color.fromRGBO(255, 255, 255, 0.8),
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ],
        ),
        Container(
          height: 57,
          width: 57,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.1),
            shape: BoxShape.circle,
          ),
          child: SvgPicture.asset(AppSvg.bookmark),
        ),
      ],
    );
  }
}

class _PostActions extends StatelessWidget {
  final String likes;
  final String comments;
  final List<String> images;
  final ValueNotifier<int> currentPage;

  const _PostActions({
    required this.likes,
    required this.comments,
    required this.images,
    required this.currentPage,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _SliderIndicator(images: images, currentPage: currentPage),
        _ActionButtons(likes: likes, comments: comments),
      ],
    );
  }
}

class _SliderIndicator extends StatelessWidget {
  final List<String> images;
  final ValueNotifier<int> currentPage;

  const _SliderIndicator({required this.images, required this.currentPage});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: currentPage,
      builder: (context, value, child) {
        return Row(
          children: List.generate(
            images.length,
            (index) => Container(
              height: 6,
              width: value == index ? 49 : 8,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: value == index ? 1 : 0.5),
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ActionButtons extends StatelessWidget {
  final String likes;
  final String comments;
  const _ActionButtons({required this.likes, required this.comments});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SvgPicture.asset(AppSvg.send, colorFilter: svgColor(Colors.white)),
        const SizedBox(height: 20),
        Column(
          children: [
            SvgPicture.asset(
              AppSvg.comment,
              colorFilter: svgColor(Colors.white),
            ),
            Text(
              comments,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        Container(
          height: 80,
          width: 59,
          decoration: BoxDecoration(
            color: const Color(0xFFFF4B4B),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                AppSvg.like,
                colorFilter: svgColor(Colors.white),
              ),
              const SizedBox(height: 5),
              Text(
                likes,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _CommentSection extends StatelessWidget {
  final String comments;
  const _CommentSection({required this.comments});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 67,
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F8F8),
        borderRadius: BorderRadius.circular(19),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          const Row(
            children: [
              ProfileItem(
                width: 27,
                height: 27,
                radius: 10,
                innerRadius: 7,
                imageUrl: 'https://picsum.photos/id/1012/200/200',
              ),
              SizedBox(width: 10),
              Text(
                'Add a comment...',
                style: TextStyle(
                  color: Color.fromRGBO(0, 0, 0, 0.6),
                  fontWeight: FontWeight.w400,
                  fontSize: 15,
                ),
              ),
            ],
          ),
          Text(
            '($comments Comments)',
            style: const TextStyle(
              color: Colors.black,
              fontWeight: FontWeight.w500,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }
}

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      decoration: BoxDecoration(
        color: const Color(0x4DFFFFFF),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: const Color(0x52000000),
            spreadRadius: -30,
            blurRadius: 124,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 44, sigmaY: 44),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    icon: const Icon(Icons.home, color: Colors.white),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.bookmark_border,
                      color: Colors.white,
                    ),
                    onPressed: () {},
                  ),
                  const SizedBox(width: 40),
                  IconButton(
                    icon: const Icon(Icons.person_outline, color: Colors.white),
                    onPressed: () {},
                  ),
                  const ProfileItem(
                    width: 30,
                    height: 30,
                    radius: 10,
                    imageUrl: 'https://placehold.co/30x30',
                  ),
                ],
              ),
              Positioned(
                top: -37.5,
                left: MediaQuery.of(context).size.width / 2 - 37.5,
                child: Container(
                  width: 75,
                  height: 75,
                  decoration: const BoxDecoration(
                    color: Color(0xFF222222),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, color: Colors.white, size: 30),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
