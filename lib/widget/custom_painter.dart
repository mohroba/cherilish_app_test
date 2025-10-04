
import 'package:flutter/cupertino.dart';
//Copy this CustomPainter code to the Bottom of the File
//Copy this CustomPainter code to the Bottom of the File
class RPSCustomPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {

    Path path_0 = Path();
    path_0.moveTo(451,228);
    path_0.cubicTo(451,346.741,337.056,443,196.5,443);
    path_0.cubicTo(55.9433,443,-58.0002,346.741,-58.0002,228);
    path_0.cubicTo(-58.0002,109.259,-133.5,-69.5,196.5,-2.50002);
    path_0.cubicTo(548,-62,451,109.259,451,228);
    path_0.close();

    Paint paint0Fill = Paint()..style=PaintingStyle.fill;
    paint0Fill.color = const Color(0xffDE3249).withOpacity(1.0);
    canvas.drawPath(path_0,paint0Fill);

  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}