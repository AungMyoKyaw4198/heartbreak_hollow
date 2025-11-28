import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_video_player.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'exmonster_explosion1_model.dart';
export 'exmonster_explosion1_model.dart';

class ExmonsterExplosion1Widget extends StatefulWidget {
  const ExmonsterExplosion1Widget({super.key});

  static String routeName = 'ExmonsterExplosion1';
  static String routePath = '/exmonsterExplosion1';

  @override
  State<ExmonsterExplosion1Widget> createState() =>
      _ExmonsterExplosion1WidgetState();
}

class _ExmonsterExplosion1WidgetState extends State<ExmonsterExplosion1Widget> {
  late ExmonsterExplosion1Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ExmonsterExplosion1Model());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(
        Duration(
          milliseconds: 1500,
        ),
      );

      context.pushNamed(
        ExmonsterExplosion2Widget.routeName,
        extra: <String, dynamic>{
          kTransitionInfoKey: TransitionInfo(
            hasTransition: true,
            transitionType: PageTransitionType.bottomToTop,
            duration: Duration(milliseconds: 1000),
          ),
        },
      );
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: Colors.black,
        body: SafeArea(
          top: true,
          child: Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: FlutterFlowVideoPlayer(
              path: 'assets/videos/Explosion.mp4',
              videoType: VideoType.asset,
              width: double.infinity,
              height: double.infinity,
              autoPlay: true,
              looping: false,
              showControls: false,
              allowFullScreen: false,
              allowPlaybackSpeedMenu: false,
              pauseOnNavigate: false,
            ),
          ),
        ),
      ),
    );
  }
}
