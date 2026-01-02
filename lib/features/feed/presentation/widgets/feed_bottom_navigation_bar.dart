import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:test_app/config/assets/svg_assets.dart';
import 'package:test_app/core/utils/svg_color.dart';
import 'package:test_app/features/feed/presentation/widgets/profile_item.dart';

class FeedBottomNavigationBar extends StatelessWidget {
  const FeedBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.center,
      children: [
        SizedBox(
          height: 100,
          child: ClipRRect(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 44, sigmaY: 44),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0x4DFFFFFF),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0x52000000),
                      spreadRadius: -30,
                      blurRadius: 124,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        // The icons on top of the bar
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              AppSvg.home,
              colorFilter: svgColor(const Color(0xFF8A76F4)),
              width: 30,
              height: 30,
            ),
            SvgPicture.asset(
              AppSvg.bookmark,
              colorFilter: svgColor(const Color(0xFFC2C2C2)),
              width: 30,
              height: 30,
            ),
            const SizedBox(width: 40), // Space for the FAB
            SvgPicture.asset(
              AppSvg.chart,
              colorFilter: svgColor(const Color(0xFFC2C2C2)),
              width: 30,
              height: 30,
            ),
            const ProfileItem(
              width: 43,
              height: 43,
              radius: 12,
              innerRadius: 8,
              imageUrl: 'https://picsum.photos/id/1011/200/200',
            ),
          ],
        ),
        // The floating action button
        Positioned(
          top: -30,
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
    );
  }
}
