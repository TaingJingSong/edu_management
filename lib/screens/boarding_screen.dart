import 'package:edu_management/register.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class BoardingScreen extends StatelessWidget {
  const BoardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CoreView<BoardingController>(
      builder: (context, model, child) {
        return Column(
          children: [
            SmoothPageIndicator(
              controller: model.controller,
              count: 6,
              axisDirection: Axis.vertical,
              effect: SlideEffect(
                spacing: 8.0,
                radius: 4.0,
                dotWidth: 24.0,
                dotHeight: 16.0,
                paintStyle: PaintingStyle.stroke,
                strokeWidth: 1.5,
                dotColor: Colors.grey,
                activeDotColor: Colors.indigo,
              ),
            ),
          ],
        );
      },
      model: BoardingController(),
      onModelReady: (context) => {},
    );
  }
}
