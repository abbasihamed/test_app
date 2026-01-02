import 'dart:ui';

ColorFilter svgColor(Color color, {BlendMode blendMode = BlendMode.srcIn}) {
  return ColorFilter.mode(color, blendMode);
}
