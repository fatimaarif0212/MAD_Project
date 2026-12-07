import 'package:flutter/material.dart';

/// Soft, calm chart colours (indigo, coral, teal). All keep >= 3:1 contrast
/// on both light and dark cards.
const kBarColors = [Color(0xFF6C6CE5), Color(0xFFE5704A), Color(0xFF1F9E8F)];
const kPatternNames = ['solid', 'lines', 'dots'];

/// Ek rectangle jo colour + pattern (solid / lines / dots) se bhara hota hai.
/// Colour ke bina bhi padha ja sake, is liye pattern alag hai.
class PatternBox extends StatelessWidget {
  const PatternBox({
    super.key,
    required this.style,
    this.width,
    this.height,
    this.radius = 0,
  });

  final int style;
  final double? width;
  final double? height;

  /// Corner radius (used by the small legend swatches).
  final double radius;

  @override
  // SizedBox gives tight constraints, so CustomPaint fills the whole box.
  Widget build(BuildContext context) => SizedBox(
        width: width,
        height: height,
        child: CustomPaint(painter: _PatternPainter(style, radius)),
      );
}

class _PatternPainter extends CustomPainter {
  _PatternPainter(this.style, this.radius);
  final int style;
  final double radius;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.clipRRect(RRect.fromRectAndRadius(rect, Radius.circular(radius)));
    canvas.drawRect(rect, Paint()..color = kBarColors[style % kBarColors.length]);

    final ink = Paint()
      ..color = Colors.white
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;

    switch (style % kPatternNames.length) {
      case 1: // diagonal lines
        for (var x = -size.height; x < size.width; x += 7) {
          canvas.drawLine(Offset(x, size.height), Offset(x + size.height, 0), ink);
        }
      case 2: // dots
        final dot = Paint()..color = Colors.white;
        for (var y = 4.0; y < size.height; y += 7) {
          for (var x = 4.0; x < size.width; x += 7) {
            canvas.drawCircle(Offset(x, y), 1.6, dot);
          }
        }
      default:
        break; // solid
    }
  }

  @override
  bool shouldRepaint(_PatternPainter old) =>
      old.style != style || old.radius != radius;
}
