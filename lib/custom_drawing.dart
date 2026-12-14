import "package:flutter/material.dart";
import 'dart:math';

class CustomDrawing extends StatefulWidget {
  const CustomDrawing({super.key});

  @override
  State<CustomDrawing> createState() => _CustomDrawingState();
}

class _CustomDrawingState extends State<CustomDrawing> with SingleTickerProviderStateMixin{

  late AnimationController controller;
  late Animation animation;

  @override
  void initState() {
    controller = AnimationController(vsync: this, duration: const Duration(seconds: 5));

    animation = CurvedAnimation(parent: controller, curve: Curves.bounceOut);
    animation.addListener((){
      setState(() {

      });
    });

    controller.repeat();
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: CustomPaint(
          size: const Size(200, 200),
          painter: PlaygroundPainter(animation: animation),
        ),
      ),
    );
  }
}

class PlaygroundPainter extends CustomPainter{
  PlaygroundPainter({required this.animation});

  final Animation animation;


  @override
  void paint(Canvas canvas, Size size) {
    canvas.translate(size.width/2, size.height/2);

    canvas.drawCircle(Offset.lerp(const Offset(0, -120), const Offset(0, 120), animation.value)!, 50, Paint()..color = Colors.red..style = PaintingStyle.fill);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}

extension on num {
  double get radians => (this * pi)/180.0;
}




