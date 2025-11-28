import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'journey_screen_widget.dart' show JourneyScreenWidget;
import 'package:flutter/material.dart';

class JourneyScreenModel extends FlutterFlowModel<JourneyScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in JourneyScreen widget.
  List<ModulesRecord>? modulesList;
  // Stores action output result for [Backend Call - Read Document] action in JourneyScreen widget.
  ReadingsRecord? nextReadingDocument;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
