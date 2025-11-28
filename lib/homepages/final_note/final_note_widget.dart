import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:provider/provider.dart';
import 'final_note_model.dart';
export 'final_note_model.dart';

class FinalNoteWidget extends StatefulWidget {
  const FinalNoteWidget({super.key});

  static String routeName = 'FinalNote';
  static String routePath = '/finalNote';

  @override
  State<FinalNoteWidget> createState() => _FinalNoteWidgetState();
}

class _FinalNoteWidgetState extends State<FinalNoteWidget> {
  late FinalNoteModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FinalNoteModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(
        Duration(
          milliseconds: 200,
        ),
      );
      if (functions.isAudioRefNull(FFAppState().audioRef) == true) {
        await actions.initializeAudioPlayerAsset(
          'assets/audios/FINAL_NOTE_FROM_HH.wav',
        );
        await actions.playAudio();
      } else {
        await actions.stopAudio();
        await actions.changeAudio(
          'assets/audios/FINAL_NOTE_FROM_HH.wav',
        );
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
        body: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            color: FlutterFlowTheme.of(context).secondaryBackground,
            image: DecorationImage(
              fit: BoxFit.cover,
              image: Image.asset(
                'assets/images/e1eb57c27905cd5af71090334f9e5e0be2826d66.png',
              ).image,
            ),
          ),
          child: Padding(
            padding: EdgeInsetsDirectional.fromSTEB(0.0, 100.0, 0.0, 50.0),
            child: Column(
              mainAxisSize: MainAxisSize.max,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(),
                    child: Padding(
                      padding:
                          EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 0.0),
                      child: SingleChildScrollView(
                        child: Column(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Text(
                              'FINAL NOTE FROM HEARTBREAK HOLLOW',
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
                            Padding(
                              padding: EdgeInsetsDirectional.fromSTEB(
                                  0.0, 10.0, 0.0, 0.0),
                              child: Text(
                                'You’ve completed the journey. You hustled through heartbreak. You faced your monsters, uncovered your truth, and stitched yourself back together, one soulwork, one scroll, one spark at a time.\n\nBut this isn’t the end. Healing isn’t a straight path. It’s a spiral. If you ever find yourself back in Clarity Caverns, meditating in The Severance Sanctum, or pacing Solara Spire, you haven’t failed. You’ve simply returned with stronger legs and a wiser heart.\n\nSo come back when needed. Revisit the places that once held your grief and let them remind you of how far you’ve come. The Mystic will be here. So will your progress, your rituals, and your rising.\n\nYou’re not just surviving anymore. You’re building something beautiful from the ruins.\n\nAnd know this:\n“Thy journey was never about forgetting them. ‘Twas always about remembering thee.”\n\nThank you for letting us walk beside you through this quest of reclamation and ultimately, freedom.\n\nNow go. The next chapter is yours to write. ',
                                style: FlutterFlowTheme.of(context)
                                    .titleSmall
                                    .override(
                                      fontFamily: FlutterFlowTheme.of(context)
                                          .titleSmallFamily,
                                      color: FlutterFlowTheme.of(context)
                                          .secondaryBackground,
                                      fontSize: 15.0,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w500,
                                      useGoogleFonts:
                                          !FlutterFlowTheme.of(context)
                                              .titleSmallIsCustom,
                                    ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: AlignmentDirectional(-1.0, 0.0),
                  child: FFButtonWidget(
                    onPressed: () async {
                      await actions.stopAudio();

                      context.goNamed(HomeScreenWidget.routeName);
                    },
                    text: 'HOME',
                    icon: Icon(
                      Icons.chevron_left_sharp,
                      size: 30.0,
                    ),
                    options: FFButtonOptions(
                      height: 40.0,
                      padding:
                          EdgeInsetsDirectional.fromSTEB(16.0, 0.0, 16.0, 0.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      color: Color(0x00332B76),
                      textStyle: FlutterFlowTheme.of(context)
                          .titleSmall
                          .override(
                            fontFamily:
                                FlutterFlowTheme.of(context).titleSmallFamily,
                            color: Colors.white,
                            letterSpacing: 0.0,
                            useGoogleFonts: !FlutterFlowTheme.of(context)
                                .titleSmallIsCustom,
                          ),
                      elevation: 0.0,
                      borderRadius: BorderRadius.circular(8.0),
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
