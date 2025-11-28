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

import 'package:gpt_markdown/gpt_markdown.dart';

class GptMarkdownWidget extends StatefulWidget {
  const GptMarkdownWidget({
    super.key,
    this.width,
    this.height,
    required this.content,
    this.fontSize,
    this.isColorWhite,
  });

  final double? width;
  final double? height;
  final String content;
  final int? fontSize;
  final bool? isColorWhite;

  @override
  State<GptMarkdownWidget> createState() => _GptMarkdownWidgetState();
}

class _GptMarkdownWidgetState extends State<GptMarkdownWidget> {
  @override
  Widget build(BuildContext context) {
    return GptMarkdown(
      widget.content,
      style: TextStyle(
        fontSize: (widget.fontSize ?? 14).toDouble(),
        color: widget.isColorWhite != null
            ? widget.isColorWhite == true
                ? Colors.white
                : Colors.black
            : Colors.black,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}
