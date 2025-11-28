import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'reading_home_widget.dart' show ReadingHomeWidget;
import 'package:flutter/material.dart';

class ReadingHomeModel extends FlutterFlowModel<ReadingHomeWidget> {
  ///  Local state fields for this page.

  bool finishedReading = false;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  RitualsRecord? ritualForThisModule;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  ReadingsRecord? nextReading;
  // Stores action output result for [Backend Call - Read Document] action in Button widget.
  LessonsRecord? currentLesson;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
