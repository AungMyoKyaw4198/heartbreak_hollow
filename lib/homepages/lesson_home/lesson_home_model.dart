import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'lesson_home_widget.dart' show LessonHomeWidget;
import 'package:flutter/material.dart';

class LessonHomeModel extends FlutterFlowModel<LessonHomeWidget> {
  ///  Local state fields for this page.

  DocumentReference? nextReadingPath;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in LessonHome widget.
  ReadingsRecord? bextReadingDocument;
  // Stores action output result for [Backend Call - Read Document] action in IconButton widget.
  ModulesRecord? currentModule;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
