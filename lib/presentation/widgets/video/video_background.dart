import 'package:flutter/material.dart';

class VideoBackground extends StatelessWidget {
  const VideoBackground({
    super.key,
    this.gradiantColors = const [Colors.transparent, Colors.black],
    this.stops = const [0.5, 1.0],
  }) : assert(stops.length == gradiantColors.length, 'Stops and Colors must be same length.');

  final List<double> stops;
  final List<Color> gradiantColors;

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            stops: stops,
            begin: AlignmentGeometry.center,
            end: AlignmentGeometry.bottomCenter,
            colors: gradiantColors,
          ),
        ),
      ),
    );
  }
}
