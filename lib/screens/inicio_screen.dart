import 'package:flutter/material.dart';
import 'package:ms_undraw/ms_undraw.dart';

import 'package:flutter/rendering.dart';

void showLayoutGuidelines() {
  debugPaintSizeEnabled = true;
}

class InicioScreen extends StatelessWidget {
  static const String routeName = 'InicioScreen';
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          _ImageBoxSuperior(size: size),
          _BoxInferior(),
          Positioned(
            top: size.height * 0.55,
            left: size.width * 0.1,
            child: SizedBox(
              height: size.height * 0.4,
              width: size.width * 0.8,
              child: Column(
                children: [
                  SizedBox(
                    width: size.width * 0.6,
                    child: Text(
                      "Let's connect with each others",
                      style: TextStyle(color: Colors.white, fontSize: 30),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 10),
                  SizedBox(
                    width: size.width * 0.6,
                    child: Text(
                      "a message is discrete communication intended by the source consumption",
                      style: TextStyle(color: Colors.white54, fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    width: size.width * 0.3,
                    height: size.height * 0.05,
                    decoration: BoxDecoration(
                      color: Color(0xfff85461),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: MaterialButton(
                      onPressed: () {},
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text(
                            "Let's start",
                            style: TextStyle(color: Colors.white),
                          ),
                          Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ImageBoxSuperior extends StatelessWidget {
  const _ImageBoxSuperior({super.key, required this.size});

  final Size size;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: size.width * 0.1,
      top: size.height * 0.1,
      child: SizedBox(
        width: size.width * 0.8,
        height: size.height * 0.35,
        child: UnDraw(
          illustration: UnDrawIllustration.mobile_testing,
          color: const Color(0xff1a1e3e),
        ),
      ),
    );
  }
}

class _BoxInferior extends StatelessWidget {
  const _BoxInferior({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: double.infinity,
      width: double.infinity,
      child: CustomPaint(painter: _BoxPainter()),
    );
  }
}

class _BoxPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    paint.color = Color(0xff1a1e3e);
    paint.strokeWidth = 30;
    paint.style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, size.height);
    path.lineTo(0, size.height * 0.6);
    path.quadraticBezierTo(
      0,
      size.height * 0.5,
      size.width * 0.25,
      size.height * 0.5,
    );
    path.lineTo(size.width * 0.7, size.height * 0.5);
    path.quadraticBezierTo(
      size.width,
      size.height * 0.5,
      size.width,
      size.height * 0.4,
    );
    path.lineTo(size.width, size.height);

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
