import 'package:flutter/material.dart';
import 'package:gradient_borders/gradient_borders.dart';

class ProfileItem extends StatelessWidget {
  const ProfileItem({
    super.key,
    this.isAdd = false,
    this.width = 86,
    this.height = 84,
    this.radius = 38,
    this.innerRadius = 36,
    this.imageUrl,
  });

  final bool? isAdd;
  final double width;
  final double height;
  final double radius;
  final double innerRadius;
  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        border: isAdd == true
            ? Border.all(
                color: const Color(0xFFFFFFFF).withValues(alpha: 0.2),
                width: 2,
              )
            : const GradientBoxBorder(
                gradient: LinearGradient(
                  colors: [Color(0xFFFF7A51), Color(0xFFFFDB5C)],
                ),
                width: 2,
              ),
      ),
      child: Center(
        child: Container(
          width: 70,
          height: 68,
          decoration: BoxDecoration(
            color: isAdd == true
                ? const Color(0xFFF8F8F8).withValues(alpha: 0.1)
                : Colors.black,
            borderRadius: BorderRadius.circular(innerRadius),
            image: (isAdd != true && imageUrl != null)
                ? DecorationImage(
                    image: NetworkImage(imageUrl!),
                    fit: BoxFit.cover,
                  )
                : null,
          ),
          child: isAdd == true
              ? const Icon(Icons.add, color: Colors.white, size: 32)
              : null,
        ),
      ),
    );
  }
}
