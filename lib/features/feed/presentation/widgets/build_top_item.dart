import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:test_app/config/assets/svg_assets.dart';
import 'package:test_app/core/utils/svg_color.dart';

class BuildTopItem extends StatelessWidget {
  const BuildTopItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SvgPicture.asset(AppSvg.menu, colorFilter: svgColor(Colors.white)),
          Container(
            width: 153,
            height: 55,
            decoration: BoxDecoration(
              color: const Color(0xFFFFFFFF).withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(28),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 53,
                    alignment: Alignment.center,
                    child: SvgPicture.asset(AppSvg.bill),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 53,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: SvgPicture.asset(AppSvg.sms),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
