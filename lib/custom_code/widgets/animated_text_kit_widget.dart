// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:animated_text_kit/animated_text_kit.dart';

class AnimatedTextKitWidget extends StatefulWidget {
  const AnimatedTextKitWidget({
    super.key,
    this.width,
    this.height,
    required this.text,
    this.speed,
    this.pause,
  });

  final double? width;
  final double? height;
  final String text;
  final int? speed;
  final int? pause;

  @override
  State<AnimatedTextKitWidget> createState() => _AnimatedTextKitWidgetState();
}

class _AnimatedTextKitWidgetState extends State<AnimatedTextKitWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: DefaultTextStyle(
        style: const TextStyle(
          fontFamily: 'Arcade Normal',
          fontWeight: FontWeight.w400,
          fontSize: 12,
          color: Colors.white,
        ),
        child: AnimatedTextKit(
          totalRepeatCount: 1,
          repeatForever: false,
          isRepeatingAnimation: false,
          pause: Duration(milliseconds: widget.pause ?? 500),
          animatedTexts: [
            TyperAnimatedText(
              widget.text,
              speed: Duration(milliseconds: widget.speed ?? 30),
            ),
          ],
        ),
      ),
    );
  }
}
