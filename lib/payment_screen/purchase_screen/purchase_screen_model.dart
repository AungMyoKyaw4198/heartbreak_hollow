import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'purchase_screen_widget.dart' show PurchaseScreenWidget;
import 'package:flutter/material.dart';

class PurchaseScreenModel extends FlutterFlowModel<PurchaseScreenWidget> {
  ///  Local state fields for this page.

  UsersRecord? currentUser;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in PurchaseScreen widget.
  UsersRecord? fetchedUserData;
  // Stores action output result for [RevenueCat - Purchase] action in Button widget.
  bool? finishedPurchase;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
