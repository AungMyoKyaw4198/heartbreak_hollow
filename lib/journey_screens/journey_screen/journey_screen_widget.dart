import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/purchase_popup_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'journey_screen_model.dart';
export 'journey_screen_model.dart';

class JourneyScreenWidget extends StatefulWidget {
  const JourneyScreenWidget({super.key});

  static String routeName = 'JourneyScreen';
  static String routePath = '/journeyScreen';

  @override
  State<JourneyScreenWidget> createState() => _JourneyScreenWidgetState();
}

class _JourneyScreenWidgetState extends State<JourneyScreenWidget> {
  late JourneyScreenModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => JourneyScreenModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.modulesList = await queryModulesRecordOnce(
        queryBuilder: (modulesRecord) => modulesRecord.orderBy('order'),
      );
      _model.nextReadingDocument = await ReadingsRecord.getDocumentOnce(
          functions
              .getNextReadingPath(currentUserDocument?.lastReadReadingId)!);
      await Future.delayed(
        Duration(
          milliseconds: 200,
        ),
      );
      if (functions.isAudioRefNull(FFAppState().audioRef) != true) {
        await actions.stopAudio();
      }
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Color(0xFF0C042E),
        body: SafeArea(
          top: true,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(10.0, 0.0, 10.0, 0.0),
                      child: AuthUserStreamWidget(
                        builder: (context) => ClipRRect(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(60.0),
                            bottomRight: Radius.circular(60.0),
                            topLeft: Radius.circular(60.0),
                            topRight: Radius.circular(60.0),
                          ),
                          child: Image.network(
                            valueOrDefault<String>(
                              currentUserPhoto,
                              'https://firebasestorage.googleapis.com/v0/b/heartbreak-hollow.firebasestorage.app/o/images%2FprofileImages%2Fanonymous.png?alt=media&token=b03b002c-7318-4298-a29e-70a9f870ed15',
                            ),
                            width: 60.0,
                            height: 60.0,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            0.0, 0.0, 10.0, 20.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              textScaler: MediaQuery.of(context).textScaler,
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: 'Hi, ',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.dmSans(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          fontSize: 30.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  ),
                                  TextSpan(
                                    text: valueOrDefault<String>(
                                      currentUserDisplayName,
                                      'User',
                                    ),
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.dmSans(
                                            fontWeight: FontWeight.w600,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryBackground,
                                          fontSize: 30.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.w600,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                        ),
                                  )
                                ],
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: FlutterFlowTheme.of(context)
                                          .bodyMediumFamily,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      letterSpacing: 0.0,
                                      useGoogleFonts:
                                          !FlutterFlowTheme.of(context)
                                              .bodyMediumIsCustom,
                                    ),
                              ),
                              textAlign: TextAlign.start,
                            ),
                            Text(
                              'The Hollow awaits.',
                              style: GoogleFonts.dmSans(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                fontSize: 15.0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Container(
                  width: double.infinity,
                  height: MediaQuery.sizeOf(context).height * 0.8,
                  decoration: BoxDecoration(),
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: Image.asset(
                          'assets/images/HH_Map_V2_1.png',
                          width: double.infinity,
                          height: MediaQuery.sizeOf(context).height * 0.65,
                          fit: BoxFit.fill,
                        ),
                      ),
                      Align(
                        alignment: AlignmentDirectional(0.0, 1.0),
                        child: Container(
                          width: double.infinity,
                          height: MediaQuery.sizeOf(context).height * 0.23,
                          decoration: BoxDecoration(),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Flexible(
                                child: Align(
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.fromSTEB(
                                        10.0, 30.0, 0.0, 0.0),
                                    child: Text(
                                      'Seven realms. Seven reckonings. Each one a page in the tale of thy rising.',
                                      textAlign: TextAlign.start,
                                      style: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            font: GoogleFonts.faunaOne(
                                              fontWeight: FontWeight.w500,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleSmall
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .secondaryBackground,
                                            fontSize: 14.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w500,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmall
                                                    .fontStyle,
                                            lineHeight: 1.5,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                              Stack(
                                children: [
                                  Align(
                                    alignment: AlignmentDirectional(0.0, -1.0),
                                    child: ClipRRect(
                                      borderRadius: BorderRadius.circular(8.0),
                                      child: Image.asset(
                                        'assets/images/output-onlinegiftools.gif',
                                        height:
                                            MediaQuery.sizeOf(context).height *
                                                0.18,
                                        fit: BoxFit.contain,
                                        alignment: Alignment(-1.0, 0.0),
                                      ),
                                    ),
                                  ),
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(8.0),
                                    child: Image.asset(
                                      'assets/images/rock.png',
                                      height: double.infinity,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: double.infinity,
                        height: MediaQuery.sizeOf(context).height * 0.65,
                        decoration: BoxDecoration(),
                        child: MasonryGridView.builder(
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverSimpleGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                          ),
                          crossAxisSpacing: 10.0,
                          mainAxisSpacing: 10.0,
                          itemCount: 7,
                          itemBuilder: (context, index) {
                            return [
                              () => Builder(
                                    builder: (context) => InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        if (functions.canAccessModule(
                                                _model.modulesList!
                                                    .elementAtOrNull(5)!
                                                    .reference,
                                                (currentUserDocument
                                                            ?.finishedModules
                                                            .toList() ??
                                                        [])
                                                    .toList(),
                                                valueOrDefault<bool>(
                                                    currentUserDocument
                                                        ?.isVipUser,
                                                    false),
                                                _model.nextReadingDocument!
                                                    .moduleId!) ==
                                            true) {
                                          context.pushNamed(
                                            ModuleHomeWidget.routeName,
                                            queryParameters: {
                                              'selectedModule': serializeParam(
                                                _model.modulesList
                                                    ?.elementAtOrNull(5),
                                                ParamType.Document,
                                              ),
                                            }.withoutNulls,
                                            extra: <String, dynamic>{
                                              'selectedModule': _model
                                                  .modulesList
                                                  ?.elementAtOrNull(5),
                                            },
                                          );
                                        } else {
                                          await showDialog(
                                            context: context,
                                            builder: (dialogContext) {
                                              return Dialog(
                                                elevation: 0,
                                                insetPadding: EdgeInsets.zero,
                                                backgroundColor:
                                                    Colors.transparent,
                                                alignment: AlignmentDirectional(
                                                        0.0, 0.0)
                                                    .resolve(Directionality.of(
                                                        context)),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    FocusScope.of(dialogContext)
                                                        .unfocus();
                                                    FocusManager
                                                        .instance.primaryFocus
                                                        ?.unfocus();
                                                  },
                                                  child: Container(
                                                    height: double.infinity,
                                                    width: double.infinity,
                                                    child:
                                                        PurchasePopupWidget(),
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        }
                                      },
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.5,
                                        height:
                                            MediaQuery.sizeOf(context).height *
                                                0.25,
                                        decoration: BoxDecoration(),
                                      ),
                                    ),
                                  ),
                              () => Builder(
                                    builder: (context) => InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        if (functions.canAccessModule(
                                                _model.modulesList!
                                                    .elementAtOrNull(6)!
                                                    .reference,
                                                (currentUserDocument
                                                            ?.finishedModules
                                                            .toList() ??
                                                        [])
                                                    .toList(),
                                                valueOrDefault<bool>(
                                                    currentUserDocument
                                                        ?.isVipUser,
                                                    false),
                                                _model.nextReadingDocument!
                                                    .moduleId!) ==
                                            true) {
                                          context.pushNamed(
                                            ModuleHomeWidget.routeName,
                                            queryParameters: {
                                              'selectedModule': serializeParam(
                                                _model.modulesList
                                                    ?.elementAtOrNull(6),
                                                ParamType.Document,
                                              ),
                                            }.withoutNulls,
                                            extra: <String, dynamic>{
                                              'selectedModule': _model
                                                  .modulesList
                                                  ?.elementAtOrNull(6),
                                            },
                                          );
                                        } else {
                                          await showDialog(
                                            context: context,
                                            builder: (dialogContext) {
                                              return Dialog(
                                                elevation: 0,
                                                insetPadding: EdgeInsets.zero,
                                                backgroundColor:
                                                    Colors.transparent,
                                                alignment: AlignmentDirectional(
                                                        0.0, 0.0)
                                                    .resolve(Directionality.of(
                                                        context)),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    FocusScope.of(dialogContext)
                                                        .unfocus();
                                                    FocusManager
                                                        .instance.primaryFocus
                                                        ?.unfocus();
                                                  },
                                                  child: Container(
                                                    height: double.infinity,
                                                    width: double.infinity,
                                                    child:
                                                        PurchasePopupWidget(),
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        }
                                      },
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.5,
                                        height:
                                            MediaQuery.sizeOf(context).height *
                                                0.17,
                                        decoration: BoxDecoration(),
                                      ),
                                    ),
                                  ),
                              () => Builder(
                                    builder: (context) => InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        if (functions.canAccessModule(
                                                _model.modulesList!
                                                    .elementAtOrNull(4)!
                                                    .reference,
                                                (currentUserDocument
                                                            ?.finishedModules
                                                            .toList() ??
                                                        [])
                                                    .toList(),
                                                valueOrDefault<bool>(
                                                    currentUserDocument
                                                        ?.isVipUser,
                                                    false),
                                                _model.nextReadingDocument!
                                                    .moduleId!) ==
                                            true) {
                                          context.pushNamed(
                                            ModuleHomeWidget.routeName,
                                            queryParameters: {
                                              'selectedModule': serializeParam(
                                                _model.modulesList
                                                    ?.elementAtOrNull(4),
                                                ParamType.Document,
                                              ),
                                            }.withoutNulls,
                                            extra: <String, dynamic>{
                                              'selectedModule': _model
                                                  .modulesList
                                                  ?.elementAtOrNull(4),
                                            },
                                          );
                                        } else {
                                          await showDialog(
                                            context: context,
                                            builder: (dialogContext) {
                                              return Dialog(
                                                elevation: 0,
                                                insetPadding: EdgeInsets.zero,
                                                backgroundColor:
                                                    Colors.transparent,
                                                alignment: AlignmentDirectional(
                                                        0.0, 0.0)
                                                    .resolve(Directionality.of(
                                                        context)),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    FocusScope.of(dialogContext)
                                                        .unfocus();
                                                    FocusManager
                                                        .instance.primaryFocus
                                                        ?.unfocus();
                                                  },
                                                  child: Container(
                                                    height: double.infinity,
                                                    width: double.infinity,
                                                    child:
                                                        PurchasePopupWidget(),
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        }
                                      },
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.5,
                                        height:
                                            MediaQuery.sizeOf(context).height *
                                                0.15,
                                        decoration: BoxDecoration(),
                                      ),
                                    ),
                                  ),
                              () => Builder(
                                    builder: (context) => InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        if (functions.canAccessModule(
                                                _model.modulesList!
                                                    .elementAtOrNull(2)!
                                                    .reference,
                                                (currentUserDocument
                                                            ?.finishedModules
                                                            .toList() ??
                                                        [])
                                                    .toList(),
                                                valueOrDefault<bool>(
                                                    currentUserDocument
                                                        ?.isVipUser,
                                                    false),
                                                _model.nextReadingDocument!
                                                    .moduleId!) ==
                                            true) {
                                          context.pushNamed(
                                            ModuleHomeWidget.routeName,
                                            queryParameters: {
                                              'selectedModule': serializeParam(
                                                _model.modulesList
                                                    ?.elementAtOrNull(2),
                                                ParamType.Document,
                                              ),
                                            }.withoutNulls,
                                            extra: <String, dynamic>{
                                              'selectedModule': _model
                                                  .modulesList
                                                  ?.elementAtOrNull(2),
                                            },
                                          );
                                        } else {
                                          await showDialog(
                                            context: context,
                                            builder: (dialogContext) {
                                              return Dialog(
                                                elevation: 0,
                                                insetPadding: EdgeInsets.zero,
                                                backgroundColor:
                                                    Colors.transparent,
                                                alignment: AlignmentDirectional(
                                                        0.0, 0.0)
                                                    .resolve(Directionality.of(
                                                        context)),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    FocusScope.of(dialogContext)
                                                        .unfocus();
                                                    FocusManager
                                                        .instance.primaryFocus
                                                        ?.unfocus();
                                                  },
                                                  child: Container(
                                                    height: double.infinity,
                                                    width: double.infinity,
                                                    child:
                                                        PurchasePopupWidget(),
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        }
                                      },
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.5,
                                        height:
                                            MediaQuery.sizeOf(context).height *
                                                0.17,
                                        decoration: BoxDecoration(),
                                      ),
                                    ),
                                  ),
                              () => Builder(
                                    builder: (context) => InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        if (functions.canAccessModule(
                                                _model.modulesList!
                                                    .elementAtOrNull(3)!
                                                    .reference,
                                                (currentUserDocument
                                                            ?.finishedModules
                                                            .toList() ??
                                                        [])
                                                    .toList(),
                                                valueOrDefault<bool>(
                                                    currentUserDocument
                                                        ?.isVipUser,
                                                    false),
                                                _model.nextReadingDocument!
                                                    .moduleId!) ==
                                            true) {
                                          context.pushNamed(
                                            ModuleHomeWidget.routeName,
                                            queryParameters: {
                                              'selectedModule': serializeParam(
                                                _model.modulesList
                                                    ?.elementAtOrNull(3),
                                                ParamType.Document,
                                              ),
                                            }.withoutNulls,
                                            extra: <String, dynamic>{
                                              'selectedModule': _model
                                                  .modulesList
                                                  ?.elementAtOrNull(3),
                                            },
                                          );
                                        } else {
                                          await showDialog(
                                            context: context,
                                            builder: (dialogContext) {
                                              return Dialog(
                                                elevation: 0,
                                                insetPadding: EdgeInsets.zero,
                                                backgroundColor:
                                                    Colors.transparent,
                                                alignment: AlignmentDirectional(
                                                        0.0, 0.0)
                                                    .resolve(Directionality.of(
                                                        context)),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    FocusScope.of(dialogContext)
                                                        .unfocus();
                                                    FocusManager
                                                        .instance.primaryFocus
                                                        ?.unfocus();
                                                  },
                                                  child: Container(
                                                    height: double.infinity,
                                                    width: double.infinity,
                                                    child:
                                                        PurchasePopupWidget(),
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        }
                                      },
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.5,
                                        height:
                                            MediaQuery.sizeOf(context).height *
                                                0.15,
                                        decoration: BoxDecoration(),
                                      ),
                                    ),
                                  ),
                              () => Builder(
                                    builder: (context) => InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        if (functions.canAccessModule(
                                                _model.modulesList!.firstOrNull!
                                                    .reference,
                                                (currentUserDocument
                                                            ?.finishedModules
                                                            .toList() ??
                                                        [])
                                                    .toList(),
                                                valueOrDefault<bool>(
                                                    currentUserDocument
                                                        ?.isVipUser,
                                                    false),
                                                _model.nextReadingDocument!
                                                    .moduleId!) ==
                                            true) {
                                          context.pushNamed(
                                            ModuleHomeWidget.routeName,
                                            queryParameters: {
                                              'selectedModule': serializeParam(
                                                _model.modulesList?.firstOrNull,
                                                ParamType.Document,
                                              ),
                                            }.withoutNulls,
                                            extra: <String, dynamic>{
                                              'selectedModule': _model
                                                  .modulesList?.firstOrNull,
                                            },
                                          );
                                        } else {
                                          await showDialog(
                                            context: context,
                                            builder: (dialogContext) {
                                              return Dialog(
                                                elevation: 0,
                                                insetPadding: EdgeInsets.zero,
                                                backgroundColor:
                                                    Colors.transparent,
                                                alignment: AlignmentDirectional(
                                                        0.0, 0.0)
                                                    .resolve(Directionality.of(
                                                        context)),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    FocusScope.of(dialogContext)
                                                        .unfocus();
                                                    FocusManager
                                                        .instance.primaryFocus
                                                        ?.unfocus();
                                                  },
                                                  child: Container(
                                                    height: double.infinity,
                                                    width: double.infinity,
                                                    child:
                                                        PurchasePopupWidget(),
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        }
                                      },
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.5,
                                        height:
                                            MediaQuery.sizeOf(context).height *
                                                0.2,
                                        decoration: BoxDecoration(),
                                      ),
                                    ),
                                  ),
                              () => Builder(
                                    builder: (context) => InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        if (functions.canAccessModule(
                                                _model.modulesList!
                                                    .elementAtOrNull(1)!
                                                    .reference,
                                                (currentUserDocument
                                                            ?.finishedModules
                                                            .toList() ??
                                                        [])
                                                    .toList(),
                                                valueOrDefault<bool>(
                                                    currentUserDocument
                                                        ?.isVipUser,
                                                    false),
                                                _model.nextReadingDocument!
                                                    .moduleId!) ==
                                            true) {
                                          context.pushNamed(
                                            ModuleHomeWidget.routeName,
                                            queryParameters: {
                                              'selectedModule': serializeParam(
                                                _model.modulesList
                                                    ?.elementAtOrNull(1),
                                                ParamType.Document,
                                              ),
                                            }.withoutNulls,
                                            extra: <String, dynamic>{
                                              'selectedModule': _model
                                                  .modulesList
                                                  ?.elementAtOrNull(1),
                                            },
                                          );
                                        } else {
                                          await showDialog(
                                            context: context,
                                            builder: (dialogContext) {
                                              return Dialog(
                                                elevation: 0,
                                                insetPadding: EdgeInsets.zero,
                                                backgroundColor:
                                                    Colors.transparent,
                                                alignment: AlignmentDirectional(
                                                        0.0, 0.0)
                                                    .resolve(Directionality.of(
                                                        context)),
                                                child: GestureDetector(
                                                  onTap: () {
                                                    FocusScope.of(dialogContext)
                                                        .unfocus();
                                                    FocusManager
                                                        .instance.primaryFocus
                                                        ?.unfocus();
                                                  },
                                                  child: Container(
                                                    height: double.infinity,
                                                    width: double.infinity,
                                                    child:
                                                        PurchasePopupWidget(),
                                                  ),
                                                ),
                                              );
                                            },
                                          );
                                        }
                                      },
                                      child: Container(
                                        width:
                                            MediaQuery.sizeOf(context).width *
                                                0.5,
                                        height:
                                            MediaQuery.sizeOf(context).height *
                                                0.15,
                                        decoration: BoxDecoration(),
                                      ),
                                    ),
                                  ),
                            ][index]();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
