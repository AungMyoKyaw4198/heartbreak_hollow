import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'onboarding_ex_files_firebase_widget.dart'
    show OnboardingExFilesFirebaseWidget;
import 'package:flutter/material.dart';

class OnboardingExFilesFirebaseModel
    extends FlutterFlowModel<OnboardingExFilesFirebaseWidget> {
  ///  Local state fields for this page.

  bool musicOn = true;

  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
