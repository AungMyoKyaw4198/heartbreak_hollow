import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/push_notifications/push_notifications_util.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'reading_home_model.dart';
export 'reading_home_model.dart';

class ReadingHomeWidget extends StatefulWidget {
  const ReadingHomeWidget({
    super.key,
    required this.selectedReading,
  });

  final ReadingsRecord? selectedReading;

  static String routeName = 'ReadingHome';
  static String routePath = '/readingHome';

  @override
  State<ReadingHomeWidget> createState() => _ReadingHomeWidgetState();
}

class _ReadingHomeWidgetState extends State<ReadingHomeWidget> {
  late ReadingHomeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ReadingHomeModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.finishedReading = valueOrDefault<bool>(
        (currentUserDocument?.finishedReadings.toList() ?? [])
                .contains(widget.selectedReading?.reference)
            ? true
            : false,
        false,
      );
      safeSetState(() {});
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
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(1.0),
          child: AppBar(
            backgroundColor: Color(0xFF0C042E),
            automaticallyImplyLeading: false,
            actions: [],
            centerTitle: false,
            toolbarHeight: 1.0,
            elevation: 0.0,
          ),
        ),
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 10.0),
                  child: Container(
                    width: double.infinity,
                    height: MediaQuery.sizeOf(context).height * 0.4,
                    decoration: BoxDecoration(),
                    child: Stack(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(10.0),
                            bottomRight: Radius.circular(10.0),
                            topLeft: Radius.circular(0.0),
                            topRight: Radius.circular(0.0),
                          ),
                          child: Image.network(
                            widget.selectedReading!.bannerImage,
                            width: double.infinity,
                            height: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                        FlutterFlowIconButton(
                          borderRadius: 8.0,
                          buttonSize: 40.0,
                          icon: Icon(
                            Icons.arrow_back_ios_rounded,
                            color: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            size: 24.0,
                          ),
                          onPressed: () async {
                            context.safePop();
                          },
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Align(
                              alignment: AlignmentDirectional(-1.0, 0.0),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    20.0, 0.0, 0.0, 0.0),
                                child: Container(
                                  width: 100.0,
                                  height: 30.0,
                                  decoration: BoxDecoration(
                                    color: Color(0xFF01A8E9),
                                    borderRadius: BorderRadius.circular(22.0),
                                  ),
                                  alignment: AlignmentDirectional(0.0, 0.0),
                                  child: RichText(
                                    textScaler:
                                        MediaQuery.of(context).textScaler,
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: 'Lesson ',
                                          style: TextStyle(),
                                        ),
                                        TextSpan(
                                          text: functions.getCurrentLesson(
                                              widget.selectedReading?.lessonId
                                                  ?.id),
                                          style: TextStyle(),
                                        )
                                      ],
                                      style: FlutterFlowTheme.of(context)
                                          .titleSmall
                                          .override(
                                            fontFamily:
                                                FlutterFlowTheme.of(context)
                                                    .titleSmallFamily,
                                            fontSize: 14.0,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.normal,
                                            useGoogleFonts:
                                                !FlutterFlowTheme.of(context)
                                                    .titleSmallIsCustom,
                                          ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Align(
                              alignment: AlignmentDirectional(-1.0, 0.4),
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    20.0, 5.0, 0.0, 5.0),
                                child: Text(
                                  valueOrDefault<String>(
                                    widget.selectedReading?.title,
                                    'The Love Fog The Love Fog The Love FogThe ',
                                  ),
                                  style: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .titleSmallFamily,
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryBackground,
                                        fontSize: 26.0,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w500,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .titleSmallIsCustom,
                                      ),
                                ),
                              ),
                            ),
                            if (_model.finishedReading == true)
                              Align(
                                alignment: AlignmentDirectional(-1.0, -1.0),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      20.0, 0.0, 0.0, 10.0),
                                  child: Container(
                                    width: 30.0,
                                    height: 30.0,
                                    decoration: BoxDecoration(
                                      color: Color(0xFF01A8E9),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.check_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      size: 24.0,
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                  child: Text(
                    valueOrDefault<String>(
                      widget.selectedReading?.title,
                      '-',
                    ),
                    style: FlutterFlowTheme.of(context).titleLarge.override(
                          fontFamily:
                              FlutterFlowTheme.of(context).titleLargeFamily,
                          color: FlutterFlowTheme.of(context).primaryText,
                          letterSpacing: 0.0,
                          useGoogleFonts:
                              !FlutterFlowTheme.of(context).titleLargeIsCustom,
                        ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(40.0, 10.0, 40.0, 10.0),
                    child: Container(
                      width: double.infinity,
                      height: MediaQuery.sizeOf(context).height * 0.3,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          fit: BoxFit.fill,
                          image: Image.asset(
                            'assets/images/Mystic_Whispers.gif',
                          ).image,
                        ),
                      ),
                      child: Align(
                        alignment: AlignmentDirectional(1.0, -1.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 10.0, 20.0, 0.0),
                          child: Container(
                            width: MediaQuery.sizeOf(context).width * 0.5,
                            decoration: BoxDecoration(),
                            alignment: AlignmentDirectional(0.0, 0.0),
                            child: Align(
                              alignment: AlignmentDirectional(-1.0, -1.0),
                              child: Text(
                                valueOrDefault<String>(
                                  widget.selectedReading?.mysticWhisper,
                                  'qweqweqweqweqweqweqweqweqweqweqweqweqweqweqweqwe',
                                ),
                                textAlign: TextAlign.start,
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      fontFamily: FlutterFlowTheme.of(context)
                                          .bodyMediumFamily,
                                      fontSize: 10.0,
                                      letterSpacing: 0.0,
                                      lineHeight: 1.2,
                                      useGoogleFonts:
                                          !FlutterFlowTheme.of(context)
                                              .bodyMediumIsCustom,
                                    ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 10.0, 20.0, 10.0),
                  child: custom_widgets.GptMarkdownWidget(
                    width: 55.0,
                    height: MediaQuery.sizeOf(context).height * 0.5,
                    content: widget.selectedReading!.content,
                    fontSize: 14,
                    isColorWhite: false,
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(0.0, 0.0),
                  child: Container(
                    decoration: BoxDecoration(),
                    child: Builder(
                      builder: (context) {
                        if (_model.finishedReading == true) {
                          return Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 20.0),
                            child: FFButtonWidget(
                              onPressed: () {
                                print('Button pressed ...');
                              },
                              text: 'Progress Saved!',
                              options: FFButtonOptions(
                                height: 40.0,
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                iconPadding: EdgeInsetsDirectional.fromSTEB(
                                    0.0, 0.0, 0.0, 0.0),
                                color: Color(0xFF00C7BE),
                                textStyle: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      fontFamily: FlutterFlowTheme.of(context)
                                          .titleSmallFamily,
                                      color: FlutterFlowTheme.of(context)
                                          .alternate,
                                      letterSpacing: 0.0,
                                      useGoogleFonts:
                                          !FlutterFlowTheme.of(context)
                                              .titleSmallIsCustom,
                                    ),
                                elevation: 0.0,
                                borderRadius: BorderRadius.circular(8.0),
                              ),
                            ),
                          );
                        } else {
                          return Column(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              FFButtonWidget(
                                onPressed: () async {
                                  if (widget.selectedReading
                                          ?.isFinalReadingLesson ==
                                      true) {
                                    if (widget
                                            .selectedReading?.isFinalReading ==
                                        true) {
                                      await currentUserReference!.update({
                                        ...createUsersRecordData(
                                          lastReadModuleId:
                                              widget.selectedReading?.moduleId,
                                          lastReadLessonId:
                                              widget.selectedReading?.lessonId,
                                          lastReadReadingId: widget
                                              .selectedReading?.reference,
                                          lastReadDatetime: DateTime
                                              .fromMillisecondsSinceEpoch(
                                                  getCurrentTimestamp
                                                      .millisecondsSinceEpoch),
                                        ),
                                        ...mapToFirestore(
                                          {
                                            'finished_modules':
                                                FieldValue.arrayUnion([
                                              widget.selectedReading?.moduleId
                                            ]),
                                            'finished_lessons':
                                                FieldValue.arrayUnion([
                                              widget.selectedReading?.lessonId
                                            ]),
                                            'finished_readings':
                                                FieldValue.arrayUnion([
                                              widget.selectedReading?.reference
                                            ]),
                                          },
                                        ),
                                      });
                                      triggerPushNotification(
                                        notificationTitle:
                                            'Milestone Celebration',
                                        notificationText:
                                            '🎉 Realm conquered! A badge now shines in thy honor. Onward, sovereign one!',
                                        notificationSound: 'default',
                                        userRefs: [currentUserReference!],
                                        initialPageName: 'HomeScreen',
                                        parameterData: {},
                                      );

                                      await currentUserReference!.update({
                                        ...mapToFirestore(
                                          {
                                            'noti': FieldValue.arrayUnion([
                                              getNotificationFirestoreData(
                                                updateNotificationStruct(
                                                  NotificationStruct(
                                                    id: 1,
                                                    title:
                                                        'Milestone Celebration',
                                                    content:
                                                        '🎉 Realm conquered! A badge now shines in thy honor. Onward, sovereign one!',
                                                    sendDate:
                                                        getCurrentTimestamp,
                                                  ),
                                                  clearUnsetFields: false,
                                                ),
                                                true,
                                              )
                                            ]),
                                          },
                                        ),
                                      });
                                    } else {
                                      await currentUserReference!.update({
                                        ...createUsersRecordData(
                                          lastReadModuleId:
                                              widget.selectedReading?.moduleId,
                                          lastReadLessonId:
                                              widget.selectedReading?.lessonId,
                                          lastReadReadingId: widget
                                              .selectedReading?.reference,
                                          lastReadDatetime: DateTime
                                              .fromMillisecondsSinceEpoch(
                                                  getCurrentTimestamp
                                                      .millisecondsSinceEpoch),
                                        ),
                                        ...mapToFirestore(
                                          {
                                            'finished_lessons':
                                                FieldValue.arrayUnion([
                                              widget.selectedReading?.lessonId
                                            ]),
                                            'finished_readings':
                                                FieldValue.arrayUnion([
                                              widget.selectedReading?.reference
                                            ]),
                                          },
                                        ),
                                      });
                                    }
                                  } else {
                                    await currentUserReference!.update({
                                      ...createUsersRecordData(
                                        lastReadModuleId:
                                            widget.selectedReading?.moduleId,
                                        lastReadLessonId:
                                            widget.selectedReading?.lessonId,
                                        lastReadReadingId:
                                            widget.selectedReading?.reference,
                                        lastReadDatetime:
                                            DateTime.fromMillisecondsSinceEpoch(
                                                getCurrentTimestamp
                                                    .millisecondsSinceEpoch),
                                      ),
                                      ...mapToFirestore(
                                        {
                                          'finished_readings':
                                              FieldValue.arrayUnion([
                                            widget.selectedReading?.reference
                                          ]),
                                        },
                                      ),
                                    });
                                  }

                                  if (FFAppState().lessonCountForToday == 3) {
                                    triggerPushNotification(
                                      notificationTitle: 'Pacing Reminder',
                                      notificationText:
                                          '🧘‍♂️ Even knights must rest. Let today\'s wisdom settle before charging ahead.',
                                      notificationSound: 'default',
                                      userRefs: [currentUserReference!],
                                      initialPageName: 'HomeScreen',
                                      parameterData: {},
                                    );
                                    FFAppState().lessonCountForToday = 0;
                                    safeSetState(() {});

                                    await currentUserReference!.update({
                                      ...mapToFirestore(
                                        {
                                          'noti': FieldValue.arrayUnion([
                                            getNotificationFirestoreData(
                                              updateNotificationStruct(
                                                NotificationStruct(
                                                  id: 1,
                                                  title: 'Pacing Reminder',
                                                  content:
                                                      '🧘‍♂️ Even knights must rest. Let today\'s wisdom settle before charging ahead.',
                                                  sendDate: getCurrentTimestamp,
                                                ),
                                                clearUnsetFields: false,
                                              ),
                                              true,
                                            )
                                          ]),
                                        },
                                      ),
                                    });
                                  } else {
                                    FFAppState().lessonCountForToday =
                                        FFAppState().lessonCountForToday + 1;
                                    safeSetState(() {});
                                  }

                                  _model.finishedReading = true;
                                  safeSetState(() {});
                                  if (widget.selectedReading?.isFinalReading ==
                                      true) {
                                    _model.ritualForThisModule =
                                        await queryRitualsRecordOnce(
                                      queryBuilder: (ritualsRecord) =>
                                          ritualsRecord.where(
                                        'module_id',
                                        isEqualTo:
                                            widget.selectedReading?.moduleId,
                                      ),
                                      singleRecord: true,
                                    ).then((s) => s.firstOrNull);

                                    context.goNamed(
                                      RitualHomeWidget.routeName,
                                      queryParameters: {
                                        'selectedRitual': serializeParam(
                                          _model.ritualForThisModule,
                                          ParamType.Document,
                                        ),
                                      }.withoutNulls,
                                      extra: <String, dynamic>{
                                        'selectedRitual':
                                            _model.ritualForThisModule,
                                      },
                                    );
                                  } else {
                                    _model.nextReading =
                                        await ReadingsRecord.getDocumentOnce(
                                            functions.getNextReadingPath(widget
                                                .selectedReading?.reference)!);
                                    _model.currentLesson =
                                        await LessonsRecord.getDocumentOnce(
                                            _model.nextReading!.lessonId!);
                                    await Future.delayed(
                                      Duration(
                                        milliseconds: 1500,
                                      ),
                                    );

                                    context.pushNamed(
                                      LessonHomeWidget.routeName,
                                      queryParameters: {
                                        'selectedLesson': serializeParam(
                                          _model.currentLesson,
                                          ParamType.Document,
                                        ),
                                      }.withoutNulls,
                                      extra: <String, dynamic>{
                                        'selectedLesson': _model.currentLesson,
                                      },
                                    );
                                  }

                                  safeSetState(() {});
                                },
                                text: 'Seal this reading',
                                options: FFButtonOptions(
                                  height: 40.0,
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      16.0, 0.0, 16.0, 0.0),
                                  iconPadding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 0.0),
                                  color: FlutterFlowTheme.of(context).accent1,
                                  textStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .override(
                                        fontFamily: FlutterFlowTheme.of(context)
                                            .titleSmallFamily,
                                        color: Colors.white,
                                        letterSpacing: 0.0,
                                        useGoogleFonts:
                                            !FlutterFlowTheme.of(context)
                                                .titleSmallIsCustom,
                                      ),
                                  elevation: 0.0,
                                  borderRadius: BorderRadius.circular(8.0),
                                ),
                              ),
                              Align(
                                alignment: AlignmentDirectional(0.0, 0.0),
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      0.0, 0.0, 0.0, 20.0),
                                  child: Text(
                                    'to save your progress.',
                                    textAlign: TextAlign.center,
                                    style: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .override(
                                          fontFamily:
                                              FlutterFlowTheme.of(context)
                                                  .titleSmallFamily,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          fontSize: 12.0,
                                          letterSpacing: 0.0,
                                          useGoogleFonts:
                                              !FlutterFlowTheme.of(context)
                                                  .titleSmallIsCustom,
                                        ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }
                      },
                    ),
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
