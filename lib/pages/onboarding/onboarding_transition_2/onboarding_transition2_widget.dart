import '/flutter_flow/flutter_flow_animations.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'onboarding_transition2_model.dart';
export 'onboarding_transition2_model.dart';

class OnboardingTransition2Widget extends StatefulWidget {
  const OnboardingTransition2Widget({super.key});

  static String routeName = 'Onboarding_Transition_2';
  static String routePath = '/onboardingTransition2';

  @override
  State<OnboardingTransition2Widget> createState() =>
      _OnboardingTransition2WidgetState();
}

class _OnboardingTransition2WidgetState
    extends State<OnboardingTransition2Widget> with TickerProviderStateMixin {
  late OnboardingTransition2Model _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  final animationsMap = <String, AnimationInfo>{};

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OnboardingTransition2Model());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(
        Duration(
          milliseconds: 200,
        ),
      );
      if (functions.isAudioRefNull(FFAppState().audioRef) == true) {
        await actions.initializeAudioPlayerAsset(
          'assets/audios/Sparkle_SFX.wav',
        );
        await actions.playAudio();
      } else {
        await actions.stopAudio();
        await actions.changeAudio(
          'assets/audios/Sparkle_SFX.wav',
        );
      }

      await Future.delayed(
        Duration(
          milliseconds: 4000,
        ),
      );

      context.goNamed(HomeScreenWidget.routeName);
    });

    animationsMap.addAll({
      'imageOnPageLoadAnimation': AnimationInfo(
        trigger: AnimationTrigger.onPageLoad,
        effectsBuilder: () => [
          VisibilityEffect(duration: 1.ms),
          ScaleEffect(
            curve: Curves.linear,
            delay: 0.0.ms,
            duration: 4000.0.ms,
            begin: Offset(-0.2, -0.2),
            end: Offset(2.0, 2.0),
          ),
        ],
      ),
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
        body: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                'assets/images/background.gif',
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                'assets/images/Transition_sparkle.gif',
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.contain,
              ),
            ).animateOnPageLoad(animationsMap['imageOnPageLoadAnimation']!),
          ],
        ),
      ),
    );
  }
}
